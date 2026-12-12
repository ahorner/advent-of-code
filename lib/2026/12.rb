RECURSIONS = 8
DIRECTIONS = {up: 0, right: 1, down: 2, left: 3}
STEPS = [[0, -1], [1, 0], [0, 1], [-1, 0]]

class Room
  attr_reader :width, :height, :doors

  def initialize(lines)
    @grid = lines.split("\n").each_with_index.each_with_object({}) do |(line, y), grid|
      line.chars.each_with_index do |char, x|
        grid[[x, y]] = char
      end
    end

    @width = @grid.keys.map(&:first).max + 1
    @height = @grid.keys.map(&:last).max + 1

    # Assumes doors can only exist in the middle of each wall. This holds for
    # the sample input provided in the problem description, and my personal
    # input, so I'm assuming it's a guaranteed characteristic of the puzzle.
    @doors = [[@width / 2, 0], [@width - 1, @height / 2], [@width / 2, @height - 1], [0, @height / 2]]
  end

  def [](x, y)
    @grid[[x, y]]
  end
end

ROOMS = INPUT.split("\n\n\n").to_h do |description|
  label, recursive_grid, mundane_grid = description.split("\n\n")
  name = label.match(/Room "(.)":/)[1]

  recursive = Room.new(recursive_grid)
  mundane = Room.new(mundane_grid)

  [name, {recursive:, mundane:}]
end

def mundane_costs(room)
  room.doors.map do |sx, sy|
    distances = {[sx, sy] => 0}
    queue = [[sx, sy]]

    until queue.empty?
      x, y = queue.shift
      STEPS.each do |dx, dy|
        nx, ny = x + dx, y + dy
        next if room[nx, ny] != "."
        next if distances.key?([nx, ny])

        distances[[nx, ny]] = distances[[x, y]] + 1
        queue << [nx, ny]
      end
    end

    room.doors.map { |door| distances[door] || Float::INFINITY }
  end
end

def best_distances(room, paths, origins)
  best = Hash.new(Float::INFINITY)
  queue = Hash.new { |h, k| h[k] = [] }

  origins.each do |origin|
    best[origin] = 0
    queue[0] << origin
  end

  until queue.empty?
    distance = queue.keys.min
    position = queue[distance].pop
    queue.delete(distance) if queue[distance].empty?

    next if distance > best[position]

    x, y, d = position

    neighbors = paths[room[x, y]][d].each_with_index.map { |c, o| [[x, y, o], c] }

    dx, dy = STEPS[d]
    nx, ny = x + dx, y + dy

    neighbors << [[nx, ny, (d + 2) % 4], 1] if nx >= 0 && nx < room.width && ny >= 0 && ny < room.height

    neighbors.each do |neighbor, cost|
      new_cost = distance + cost
      next unless new_cost < best[neighbor]

      best[neighbor] = new_cost
      queue[new_cost] << neighbor
    end
  end

  best
end

def recursive_costs(room, paths)
  doors = room.doors.map.with_index { |(x, y), i| [x, y, i] }

  doors.map do |door|
    best = best_distances(room, paths, [door])
    doors.map { |d| best[d] }
  end
end

levels = [ROOMS.to_h { |name, map| [name, mundane_costs(map[:mundane])] }]
(1..RECURSIONS).each do |depth|
  levels[depth] = ROOMS.to_h do |name, map|
    [name, recursive_costs(map[:recursive], levels[depth - 1])]
  end
end

room = ROOMS["T"][:recursive]
origins = room.height.times.map { |y| [0, y, DIRECTIONS[:left]] }
distances = best_distances(room, levels[RECURSIONS], origins)
best = room.height.times.map { |y| distances[[room.width - 1, y, DIRECTIONS[:right]]] }.min

solve!("The minimum steps from the front door to the receiving department is:", best)
