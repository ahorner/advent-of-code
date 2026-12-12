require "spec_helper"

RSpec.describe "Day 11: Sprawling Warehouse" do
  let(:runner) { Runner.new("2026/11") }
  let(:input) do
    <<~TXT
      acc = acc + 48 if acc < 460
      acc = 1538 - acc
      acc = 2109 - acc if acc > 1055
      acc = acc + 513
      acc = acc + -8 if acc > 1554
      acc = 3937 - acc
      acc = 4773 - acc if acc > 2385
      acc = acc + 1 if acc > 2380
      acc = 4765 - acc if acc < 2382
      acc = acc + -1 if acc < 2384
      acc = 4769 - acc if acc < 2385
      acc = acc + -359
    TXT
  end

  describe "Part One" do
    let(:solution) { runner.execute!(input, part: 1) }

    it "finds the location ID of the requested item" do
      expect(solution).to eq(3545)
    end
  end

  describe "Part Two" do
    let(:solution) { runner.execute!(input, part: 2) }

    it "finds the number of location IDs that produce the requested item" do
      expect(solution).to eq(40)
    end
  end
end
