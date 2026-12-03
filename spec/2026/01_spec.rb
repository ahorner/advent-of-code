require "spec_helper"

RSpec.describe "Day 1: Dusty Shed" do
  let(:runner) { Runner.new("2026/01") }
  let(:input) do
    <<~TXT
      57
      57
      55
      57
      76
      78
      57
      45
      43
      78
      43
      76
      43
      78
      57
      45
      57
      76
      43
      43
      76
    TXT
  end

  describe "Part One" do
    let(:solution) { runner.execute!(input, part: 1) }

    it "finds the product of the three most common IDs" do
      expect(solution).to eq(186276)
    end
  end

  describe "Part Two" do
    let(:solution) { runner.execute!(input, part: 2) }

    it "finds the product of the three least common IDs" do
      expect(solution).to eq(193050)
    end
  end
end
