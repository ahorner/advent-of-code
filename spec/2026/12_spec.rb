require "spec_helper"

RSpec.describe "Day 12: Unfathomable Workshop" do
  let(:runner) { Runner.new("2026/12") }
  let(:input) do
    <<~TXT
      Room "T":

      92tt9
      2929t
      TTt2T
      ttt29
      99t9t

      ##.##
      ##..#
      ..#..
      #...#
      ##.##


      Room "t":

      t9tt9
      9t2tt
      t9t9t
      tt22t
      9tt29

      ##.##
      ##..#
      ..#..
      #..##
      ##.##


      Room "9":

      92229
      ttt9t
      t2ttt
      t9t29
      9tt9t

      ##.##
      ###.#
      ..#..
      #.###
      ##.##


      Room "2":

      92299
      222t2
      222t2
      9t222
      29229

      ##.##
      #..##
      ..#..
      ##..#
      ##.##
    TXT
  end

  describe "Part One" do
    let(:solution) { runner.execute!(input, part: 1) }

    it "finds the number of instructions needed to get to the receiving department" do
      expect(solution).to eq(19472200)
    end
  end
end
