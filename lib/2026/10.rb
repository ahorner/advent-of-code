class PriorityQueue
  def initialize
    @queue = Hash.new { |hash, priority| hash[priority] = [] }
    @min_priority = Float::INFINITY
  end

  def add(priority, item)
    @queue[priority] << item
    @min_priority = [@min_priority, priority].min
  end

  def next
    item = @queue[@min_priority].shift

    if @queue[@min_priority].empty?
      @queue.delete(@min_priority)
      @min_priority = @queue.keys.min || Float::INFINITY
    end

    item
  end

  def empty?
    @queue.empty?
  end
end

class Region
  STEPS = [[1, 0], [-1, 0], [0, 1], [0, -1]]
  WALKABLE_TILES = [".", "S", "@"]

  def initialize(map)
    @map = map
    @robots = map.keys.select { |position| map[position] == "@" }
    @shelters = map.keys.select { |position| map[position] == "S" }
  end

  def min_steps
    distances = distance_map(@shelters)
    @robots.sum { |robot| distances[robot] }
  end

  def broadcast_steps
    distances = distance_map(@shelters)

    estimator = ->(robots) { robots.map { |robot| distances[robot] }.max }

    queue = PriorityQueue.new
    queue.add(0, [@robots, 0])
    best = {@robots => 0}

    until queue.empty?
      robots, steps = queue.next
      break steps if robots.all? { |robot| distances[robot] == 0 }

      STEPS.each do |dx, dy|
        new_positions = robots.map do |x, y|
          test = [x + dx, y + dy]
          WALKABLE_TILES.include?(@map[test]) ? test : [x, y]
        end

        new_steps = steps + 1

        next if best[new_positions] && best[new_positions] <= new_steps
        best[new_positions] = new_steps

        queue.add(
          new_steps + estimator.call(new_positions),
          [new_positions, new_steps]
        )
      end
    end
  end

  private

  def distance_map(starts)
    distances = starts.to_h { |start| [start, 0] }
    queue = starts.dup

    until queue.empty?
      x, y = queue.shift

      STEPS.each do |dx, dy|
        position = [x + dx, y + dy]
        next unless WALKABLE_TILES.include?(@map[position])
        next if distances.key?(position)

        distances[position] = distances[[x, y]] + 1
        queue << position
      end
    end

    distances
  end
end

REGIONS = INPUT.split("\n\n").map do |region|
  Region.new(region.split("\n").each_with_index.each_with_object({}) do |(row, y), map|
    row.chars.each_with_index do |cell, x|
      map[[x, y]] = cell
    end
  end)
end

solve!(
  "The minimum independent steps to get all robots to a shelter is:",
  REGIONS.map(&:min_steps).reduce(:*)
)
solve!(
  "The minimum broadcast steps to get all robots to a shelter is:",
  REGIONS.map(&:broadcast_steps).reduce(:*)
)
