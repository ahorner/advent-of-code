class MainBoard
  STEPS = {
    up: [0, -1],
    right: [1, 0],
    down: [0, 1],
    left: [-1, 0]
  }

  OPPOSITES = {up: :down, right: :left, down: :up, left: :right}

  ADJACENCIES = {
    "|" => %i[up down],
    "-" => %i[right left],
    "F" => %i[right down],
    "7" => %i[down left],
    "L" => %i[up right],
    "J" => %i[up left]
  }
  TRACES = ADJACENCIES.invert

  BASE_TIMES = {
    "|" => 2,
    "-" => 3,
    "F" => 5,
    "7" => 7,
    "L" => 11,
    "J" => 13
  }

  def initialize(board)
    @board = board
    @locked = Set.new
    @damaged = board.keys.select { |position| board[position] == "." }.to_set
    @paths = {}

    @board.each { |position, trace| connect!(position) if ADJACENCIES.key?(trace) }
  end

  def repair!(full: false)
    loop do
      changes = @damaged.count do |position|
        trace = deduce(position, locking: full)
        next false unless trace

        fix!(position, trace)
        true
      end

      break if changes == 0
    end
  end

  def print_time
    @board.sum do |(x, y), trace|
      BASE_TIMES.fetch(trace, 0) * (1 + y + x * 1000)
    end
  end

  private

  def deduce(position, locking:)
    connections = STEPS.keys.to_h { |dir| [dir, connection(position, dir, locking:)] }
    certain = connections.keys.select { |dir| connections[dir] }
    return TRACES[certain] if certain.size == 2

    possible = connections.keys.reject { |dir| connections[dir] == false }
    TRACES[possible] if possible.size == 2
  end

  def connection(position, dir, locking:)
    neighbor = step(position, dir)
    return false if locking && @locked.include?([position, neighbor])

    case @board[neighbor]
    when nil, "#" then false
    when "." then nil
    else ADJACENCIES[@board[neighbor]].include?(OPPOSITES[dir])
    end
  end

  def fix!(position, trace)
    @board[position] = trace
    @damaged.delete(position)
    connect!(position)
  end

  def connect!(position)
    connected = neighbors(position).select { |neighbor| @paths.key?(neighbor) }

    if connected.size == 2 && @paths[connected[0]] == connected[1]
      connected.each { |neighbor| @paths.delete(neighbor) }
      return
    end

    a, b = connected.map { |neighbor| @paths.delete(neighbor) }
    a ||= position
    b ||= position

    @paths[a] = b
    @paths[b] = a

    lock!(a, b)
  end

  def lock!(a, b)
    return if a == b
    return if @damaged.size <= 2

    damaged_a, damaged_b = [a, b].map do |position|
      neighbors(position).detect { |neighbor| @board[neighbor] == "." }
    end

    return unless damaged_a && damaged_b && adjacent?(damaged_a, damaged_b)

    @locked << [damaged_a, damaged_b]
    @locked << [damaged_b, damaged_a]
  end

  def neighbors(position)
    ADJACENCIES[@board[position]].map { |dir| step(position, dir) }
  end

  def step((x, y), dir)
    dx, dy = STEPS[dir]
    [x + dx, y + dy]
  end

  def adjacent?((ax, ay), (bx, by))
    (ax - bx).abs + (ay - by).abs == 1
  end
end

MAIN_BOARD = MainBoard.new(
  INPUT.split("\n").each_with_index.each_with_object({}) do |(line, y), board|
    line.chars.each_with_index do |char, x|
      board[[x, y]] = char
    end
  end
)

MAIN_BOARD.repair!

solve!(
  "The total print time for a partially-repaired mainboard is:",
  MAIN_BOARD.print_time
)

MAIN_BOARD.repair!(full: true)

solve!(
  "The total print time for a fully-repaired mainboard is:",
  MAIN_BOARD.print_time
)
