BUTTONS = INPUT.split("] [").map { |button| button.tr("[]", "") }

INSTRUCTIONS = {
  append: /\A(\d)\z/,
  multiply: /\A\*(\d)\z/,
  divide: /\A\/(\d)\z/,
  replace: /\A(\d)->(\d)\z/,
  octal: /\Aoct\z/,
  backspace: /\Abksp\z/
}

ACTIONS = {
  append: ->(display, n) { (display == "0") ? n : display + n },
  multiply: ->(display, n) { (display.to_i * n.to_i).to_s },
  divide: ->(display, n) { (display.to_i / n.to_i).to_s },
  replace: ->(display, a, b) { display.tr(a, b) },
  octal: ->(display) { display.to_i.to_s(8) },
  backspace: ->(display) { display[0...-1] }
}

def display_after(sequence, start = "0")
  sequence.reduce(start) do |display, button|
    case button
    when INSTRUCTIONS[:append]
      ACTIONS[:append].call(display, $1)
    when INSTRUCTIONS[:multiply]
      ACTIONS[:multiply].call(display, $1)
    when INSTRUCTIONS[:divide]
      ACTIONS[:divide].call(display, $1)
    when INSTRUCTIONS[:replace]
      ACTIONS[:replace].call(display, $1, $2)
    when INSTRUCTIONS[:octal]
      ACTIONS[:octal].call(display)
    when INSTRUCTIONS[:backspace]
      ACTIONS[:backspace].call(display)
    end
  end
end

values = Set.new
(0..3).each do |n|
  BUTTONS.repeated_permutation(n).each do |sequence|
    values << display_after(sequence).to_i
  end
end

solve!("The sum of possible values within three button presses is:", values.sum)

MAX_DIGITS = 4

def possible_values(buttons)
  seen = Set.new
  queue = ["0"]

  until queue.empty?
    display = queue.shift
    buttons.each do |button|
      next_display = display_after([button], display)
      next if next_display.size > MAX_DIGITS || seen.include?(next_display)

      seen << next_display
      queue << next_display
    end
  end

  seen.to_a
end

solve!(
  "The sum of all possible values within the display limit is:",
  possible_values(BUTTONS).map(&:to_i).sum
)
