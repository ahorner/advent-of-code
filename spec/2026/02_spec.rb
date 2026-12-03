require "spec_helper"

RSpec.describe "Day 2: Fulminating Farmland" do
  let(:runner) { Runner.new("2026/02") }

  describe "Part One" do
    it "calculates the distance the program would cause the robot to travel" do
      expect(runner.execute!("obbvb", part: 1)).to eq(16)
      expect(runner.execute!("roygbv", part: 1)).to eq(11)
      expect(runner.execute!("vbgyor", part: 1)).to eq(30)
      expect(runner.execute!("vvvvvv", part: 1)).to eq(35)
    end
  end

  describe "Part Two" do
    it "calculates the furthest distance the robot can travel" do
      expect(runner.execute!("rybryb", part: 2)).to eq(32)
      expect(runner.execute!("vrvbvg", part: 2)).to eq(33)
      expect(runner.execute!("groovyyoyo", part: 2)).to eq(55)
      expect(runner.execute!("roygbvroygbvroygbv", part: 2)).to eq(103)
    end
  end
end
