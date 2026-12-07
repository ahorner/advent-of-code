GRID = INPUT.split("\n").each_with_object({}) do |instruction, hash|
  source, targets = instruction.split("-")
  hash[source] ||= []

  destinations = targets.split(",")
  hash[source].concat(destinations)
  destinations.each do |destination|
    hash[destination] ||= []
    hash[destination].concat([source])
  end
end

def corners(grid)
  grid.select { |_, connections| connections.size == 2 }.keys
end

def distances(target, grid)
  steps = {target => 0}
  queue = [target]

  until queue.empty?
    current = queue.shift
    grid[current].each do |neighbor|
      next if steps.key?(neighbor)
      steps[neighbor] = steps[current] + 1
      queue << neighbor
    end
  end

  steps
end

def center(grid)
  corner_distances = corners(grid).map { |corner| distances(corner, grid) }

  grid.keys.detect do |light|
    corner_distances.map { |distances| distances[light] }.uniq.size == 1
  end
end

solve!("The center light has an ID of:", center(GRID))

def coordinates(grid)
  origin, *others = corners(grid)

  d_origin = distances(origin, grid)
  closest = others.min_by { |corner| d_origin[corner] }
  d_closest = distances(closest, grid)

  width = d_origin[closest]

  grid.keys.each_with_object({}) do |light, coords|
    x = (d_origin[light] - d_closest[light] + width) / 2
    y = (d_origin[light] + d_closest[light] - width) / 2

    coords[light] = [x, y]
  end
end

def orient(grid, milestones)
  base = coordinates(grid)
  light_1, (x_1, y_1) = milestones.first

  [
    ->(x, y) { [x, y] },
    ->(x, y) { [-y, x] },
    ->(x, y) { [-x, -y] },
    ->(x, y) { [y, -x] },
    ->(x, y) { [y, x] },
    ->(x, y) { [-x, y] },
    ->(x, y) { [-y, -x] },
    ->(x, y) { [x, -y] }
  ].each do |symmetry|
    rx, ry = symmetry.call(*base[light_1])
    dx, dy = x_1 - rx, y_1 - ry

    locate = ->(light) {
      x, y = symmetry.call(*base[light])
      [x + dx, y + dy]
    }

    return locate if milestones.all? { |id, expected| locate.call(id) == expected }
  end
end

GOAL ||= "2026"
MILESTONE_1 ||= [47, 30]
MILESTONE_2 ||= [29, 59]
MILESTONE_3 ||= [56, 35]

orientation = orient(GRID, {"1" => MILESTONE_1, "2" => MILESTONE_2, "3" => MILESTONE_3})

solve!("#{GOAL} is located at:", orientation.call(GOAL).join(","))
