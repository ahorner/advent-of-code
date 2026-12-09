require "spec_helper"

RSpec.describe "Day 8: Word Pass" do
  let(:runner) { Runner.new("2026/08") }
  let(:input) do
    <<~TXT
      Seed: abcde
      Password start: 60
      Password length: 8
    TXT
  end

  describe "Part One" do
    let(:solution) { runner.execute!(input, part: 1) }

    it "computes the password from the parameters" do
      expect(solution).to eq("dceacbed")
    end
  end

  describe "Part Two" do
    let(:solution) { runner.execute!(input, part: 2) }

    it "computes the password from the parameters plus the offset" do
      expect(solution).to eq("edebcaac")
    end
  end
end
