BARCODES = INPUT.split("\n").map(&:chars)

def produces?(sequence, barcode)
  test_sequence = sequence.dup

  (test_sequence.size...barcode.size).each do |i|
    index = i % test_sequence.size
    color = test_sequence[index]
    return false if color != "?" && barcode[i] != "?" && color != barcode[i]

    if color == "?"
      test_sequence[index] = barcode[i]
    end
  end

  true
end

def sequence_for(barcode)
  size = 1

  loop do
    sequence = barcode.first(size)
    break sequence if sequence.size == barcode.size
    break sequence if produces?(sequence, barcode)

    size += 1
  end
end

solve!(
  "The sum of instructions needed to produce every barcode is:",
  BARCODES.sum { |barcode| sequence_for(barcode).size }
)
solve!(
  "The instructions needed to create one consolidated barcode is:",
  sequence_for(BARCODES.flatten).size
)
