require "spec_helper"

RSpec.describe "Day 4: Perilous Pier" do
  let(:runner) { Runner.new("2026/04") }

  describe "Part One" do
    let(:input) do
      <<~TXT
        rgbrgbrgbr
        ?rv
        o??v???y
        ??bg?v??
        ??b?????
        ???
      TXT
    end

    let(:solution) { runner.execute!(input, part: 1) }

    it "finds the number of instructions needed to produce every barcode" do
      expect(solution).to eq(16)
    end
  end

  describe "Part Two" do
    let(:input) do
      <<~TXT
        rro??
        ?g
        ?g???
        ??r?????
        ??g?
        ??
        yy?v?o
        ???v
        b?g??
        ?y??v?or
        ????r?o
        ??
        ?????
        ?r??v?r
      TXT
    end

    let(:solution) { runner.execute!(input, part: 2) }

    it "finds the number of instructions needed to produce one consolidated barcode" do
      expect(solution).to eq(16)
    end
  end
end
