require "spec_helper"

RSpec.describe "Day 6: Obscured Airfield" do
  let(:runner) { Runner.new("2026/06") }
  let(:input) do
    <<~TXT
      7-8
      6-9,8
      1-4,6
      5-7,6,2
      9-2,4
      3-1
      8-3
    TXT
  end

  describe "Part One" do
    let(:solution) { runner.execute!(input, part: 1) }

    it "finds the ID of the central light" do
      expect(solution).to eq("6")
    end
  end

  describe "Part Two" do
    let(:solution) do
      runner.execute!(
        input,
        part: 2,
        GOAL: "7",
        MILESTONE_1: [11, 20],
        MILESTONE_2: [10, 22],
        MILESTONE_3: [12, 20]
      )
    end

    it "orients the grid based on milestones" do
      expect(solution).to eq("12,22")
    end
  end
end
