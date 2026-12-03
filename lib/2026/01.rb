IDS = INPUT.split("\n").map(&:to_i)

ranked = IDS.tally.sort_by(&:last)

solve!("The product of the three most common IDs is:", ranked.last(3).map(&:first).reduce(:*))
solve!("The product of the three least common IDs is:", ranked.first(3).map(&:first).reduce(:*))
