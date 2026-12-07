LOCATION_MATCHERS = {
  at: /(\w+) is at (-?\d+),(-?\d+)/,
  from: /(\w+) is ([+-]\d+),([+-]\d+) from (\w+)/,
  between: /(\w+) is between (\w+) and (\w+)/
}

Rule = Data.define(:coefficients, :rhs) do
  def substitute(location, other)
    k = coefficients[location]
    other_coeffs = other.coefficients.transform_values { |v| -k * v }
    coeffs = coefficients.merge(other_coeffs) { |_, a, b| a + b }

    Rule.new(
      coefficients: coeffs.reject { |_, v| v.zero? },
      rhs: rhs.zip(other.rhs).map { |a, b| a - (k * b) }
    )
  end

  def scale(k)
    Rule.new(
      coefficients: coefficients.transform_values { |v| v.quo(k) },
      rhs: rhs.map { |v| v.quo(k) }
    )
  end

  def references?(location)
    coefficients.key?(location)
  end

  def empty?
    coefficients.empty?
  end
end

RULES = INPUT.split("\n").map do |line|
  case line
  when LOCATION_MATCHERS[:at]
    Rule.new(coefficients: {$1 => 1}, rhs: [$2.to_i, $3.to_i])
  when LOCATION_MATCHERS[:from]
    Rule.new(coefficients: {$1 => 1, $4 => -1}, rhs: [$2.to_i, $3.to_i])
  when LOCATION_MATCHERS[:between]
    Rule.new(coefficients: {$1 => 2, $2 => -1, $3 => -1}, rhs: [0, 0])
  end
end

def plot(rules)
  solutions = rules.each_with_object({}) do |rule, solved|
    rule.coefficients.each_key do |l|
      rule = rule.substitute(l, solved[l]) if solved.key?(l)
    end

    next if rule.empty?

    l, k = rule.coefficients.first
    rule = rule.scale(k)

    solved.transform_values! { |r| r.references?(l) ? r.substitute(l, rule) : r }
    solved[l] = rule
  end

  solutions.transform_values { |r| r.rhs.map(&:to_i) }
end

map = plot(RULES)
solve!("The SHOVEL is at:", map["SHOVEL"].join(","))
solve!("The X is at:", map["X"].join(","))
