MAP = INPUT.split("\n").each_with_object({}).each_with_index do |(line, trees), y|
  line.chars.each_with_index do |char, x|
    trees[[x, y]] = true if char == "#"
  end
end

def squares(map, rotated: false)
  trees = map.keys
  trees.sum do |(x, y)|
    trees.count do |(x2, y2)|
      next false unless x2 > x && y2 >= y

      size = x2 - x
      skew = y2 - y

      next false if !rotated && skew != 0

      map[[x - skew, y + size]] && map[[x2 - skew, y2 + size]]
    end
  end
end

solve!("The number of grid-aligned tree squares is:", squares(MAP))
solve!("The number of rotated tree squares is:", squares(MAP, rotated: true))
