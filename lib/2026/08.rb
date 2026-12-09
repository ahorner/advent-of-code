MATCHER = %r{
  Seed:\ (?<seed>\w+)\n
  Password\ start:\ (?<start>\d+)\n
  Password\ length:\ (?<length>\d+)
}x

PARAMETERS = INPUT.match(MATCHER).named_captures.transform_keys(&:to_sym).tap do |h|
  h[:start] = h[:start].to_i
  h[:length] = h[:length].to_i
end

def char_at(seed, index)
  length = seed.length

  while index >= length
    segment = Integer.sqrt(2 * (index - length))

    if length + segment * (segment + 1) / 2 > index
      segment -= 1
    elsif length + (segment + 1) * (segment + 2) / 2 <= index
      segment += 1
    end

    adjustment = index - (length + segment * (segment + 1) / 2)
    index = 2 * segment - adjustment
  end

  seed[index]
end

def password(seed:, start:, length:)
  length.times.map { |i| char_at(seed, start - 1 + i) }.join
end

solve!("The password using the base start is:", password(**PARAMETERS))

OFFSET = 100000000000000

solve!("The password using the base start + #{OFFSET} is:", password(
  **PARAMETERS, start: PARAMETERS[:start] + OFFSET
))
