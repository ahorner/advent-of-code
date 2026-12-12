MATCHERS = {
  condition: /acc (?<comparator><|>) (?<value>-?\d+)/,
  addition: /acc = acc \+ (?<value>-?\d+)/,
  subtraction: /acc = (?<value>-?\d+) - acc/
}

Instruction = Data.define(:operator, :value, :comparator, :basis) do
  def execute(acc)
    satisfied?(acc) ? perform(acc) : acc
  end

  def partition(range)
    return [range, nil] if comparator.nil?

    low, high = range.begin, range.end

    if comparator == "<"
      passes = [low, [high, basis - 1].min]
      fails = [[low, basis].max, high]
    else
      passes = [[low, basis + 1].max, high]
      fails = [low, [high, basis].min]
    end

    [passes, fails].map { |l, h| (l <= h) ? l..h : nil }
  end

  def apply(range)
    low, high = range.begin, range.end
    (operator == :add) ? (low + value..high + value) : (value - high..value - low)
  end

  private

  def perform(acc)
    case operator
    when :add then acc + value
    when :sub then value - acc
    end
  end

  def satisfied?(acc)
    case comparator
    when "<" then acc < basis
    when ">" then acc > basis
    when nil then true
    end
  end
end

INSTRUCTIONS = INPUT.split("\n").map do |line|
  operation, comparison = line.split(" if ")

  comparator, basis = case comparison
  when MATCHERS[:condition] then [$~[:comparator], $~[:value].to_i]
  else [nil, nil]
  end

  operator, value = case operation
  when MATCHERS[:addition] then [:add, $~[:value].to_i]
  when MATCHERS[:subtraction] then [:sub, $~[:value].to_i]
  end

  Instruction.new(operator:, value:, comparator:, basis:)
end

ITEM_NUMBER = 2026

def execute(instructions, item)
  instructions.reduce(item) do |acc, instruction|
    instruction.execute(acc)
  end
end

solve!("The location ID for item 2026 is:", execute(INSTRUCTIONS, ITEM_NUMBER))

def consolidate(ranges)
  events = Hash.new(0)
  ranges.each do |range, c|
    events[range.begin] += c
    events[range.end + 1] += -c
  end

  occurences = 0

  events.keys.sort.each_cons(2).each_with_object([]) do |(low, high), consolidated|
    occurences += events[low]
    next consolidated if occurences.zero?

    last = consolidated.last

    if last && last[1] == occurences && last[0].end == low - 1
      last[0] = (last[0].begin..high - 1)
    else
      consolidated << [(low..high - 1), occurences]
    end
  end
end

def input_count(instructions, item)
  ranges = instructions.reduce([[-Float::INFINITY..Float::INFINITY, 1]]) do |ranges, instruction|
    next_ranges = ranges.flat_map do |range, c|
      passes, fails = instruction.partition(range)

      [passes && [instruction.apply(passes), c], fails && [fails, c]].compact
    end

    consolidate(next_ranges)
  end

  ranges.find { |range, _| range.cover?(item) }&.last || 0
end

solve!("Possible inputs for item 2026 are:", input_count(INSTRUCTIONS, ITEM_NUMBER))
