require "spec_helper"

RSpec.describe "Day 10: Icy Expanse" do
  let(:runner) { Runner.new("2026/10") }
  let(:input) do
    <<~TXT
      ###################
      #@#...#@....#@....#
      #.#.#.#.###.#.#####
      #...#.#.#.#.#.#...#
      #.#####.#.#.#.#.#.#
      #....S#...#S#...#S#
      ###################

      #########################
      #@..#.#@....#@..#.#@....#
      #.###.#.#####.#.#.#####.#
      #.....#.#...#.#.#.#.#...#
      #####.#.#.###.###.#.#.###
      #....S#....S#....S#....S#
      #########################

      #########################
      #@..#...#@....#.#@......#
      #.#.#.#.#.#####.#.#.#####
      #.#...#.#.#.....#.#.....#
      #.#######.#.###.#.#####.#
      #...#...#.#...#.#.#...#.#
      #.#.#.###.###.#.#.###.#.#
      #.#....S#.....#S#...#..S#
      #########################
    TXT
  end

  describe "Part One" do
    let(:solution) { runner.execute!(input, part: 1) }

    it "computes the minimum instructions for every region" do
      expect(solution).to eq(28 * 36 * 48)
    end
  end

  describe "Part Two" do
    let(:solution) { runner.execute!(input, part: 2) }

    it "computes the minimum broadcast instructions for every region" do
      expect(solution).to eq(21 * 16 * 34)
    end
  end
end
