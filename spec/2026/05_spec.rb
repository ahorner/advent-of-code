require "spec_helper"

RSpec.describe "Day 5: Rhythmic Factory" do
  let(:runner) { Runner.new("2026/05") }
  let(:input) do
    <<~TXT
      [9] [*9] [/2] [1->9] [oct] [bksp]
    TXT
  end

  describe "Part One" do
    let(:solution) { runner.execute!(input, part: 1) }

    it "sums the reachable numbers" do
      expect(solution).to eq(4268)
    end
  end

  describe "Part Two" do
    let(:solution) { runner.execute!(input, part: 2) }

    it "sums all possible numbers within any number of button presses" do
      expect(solution).to eq(35332647)
    end
  end
end
