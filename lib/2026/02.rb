PROGRAM = INPUT.chars

RAINBOW = ["r", "o", "y", "g", "b", "v"]

def distance(program)
  program.reduce(0) do |position, color|
    move = (color == RAINBOW[position % RAINBOW.size]) ?
    6 :
    (RAINBOW.index(color) - (position % RAINBOW.size)) % RAINBOW.size
    position + move
  end
end

solve!("Finds the total distance the robot would travel:", distance(PROGRAM))

DISTANCES = RAINBOW.to_h { |color, index| [color, distance([color])] }
optimized = PROGRAM.sort_by { |color| -DISTANCES[color] }

solve!("Finds the furthest distance the robot can travel:", distance(optimized))
