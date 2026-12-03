require "spec_helper"

RSpec.describe "Day 3: Foggy Forest" do
  let(:runner) { Runner.new("2026/03") }

  describe "Part One" do
    let(:solution) { runner.execute!(input, part: 1) }

    it "counts the number of grid-aligned squares in the input" do
      expect(runner.execute!(<<~TXT, part: 1)).to eq(1)
        #...#
        .....
        .....
        .....
        #...#
      TXT

      expect(runner.execute!(<<~TXT, part: 1)).to eq(1)
        .#..#
        .....
        .....
        .#..#
        .....
      TXT

      expect(runner.execute!(<<~TXT, part: 1)).to eq(1)
        .....
        .....
        .##..
        .##..
        .....
      TXT

      expect(runner.execute!(<<~TXT, part: 1)).to eq(1)
        #.###
        .##.#
        ##.##
        .#.#.
        .##.#
      TXT

      expect(runner.execute!(<<~TXT, part: 1)).to eq(2)
        #..#
        .##.
        .##.
        #..#
      TXT

      expect(runner.execute!(<<~TXT, part: 1)).to eq(2)
        #...#
        .....
        ..#.#
        .....
        #.#.#
      TXT

      expect(runner.execute!(<<~TXT, part: 1)).to eq(2)
        #...#..
        .......
        ..#...#
        .......
        #...#..
        .......
        ..#...#
      TXT

      expect(runner.execute!(<<~TXT, part: 1)).to eq(2)
        .##..
        .##.#
        .....
        #.##.
        ..##.
      TXT

      expect(runner.execute!(<<~TXT, part: 1)).to eq(5)
        #.#.#
        .....
        #.#.#
        .....
        #.#.#
      TXT

      expect(runner.execute!(<<~TXT, part: 1)).to eq(30)
        #####
        #####
        #####
        #####
        #####
      TXT
    end
  end

  describe "Part Two" do
    it "counts the number of rotationally-aligned squares in the input" do
      expect(runner.execute!(<<~TXT, part: 2)).to eq(1)
        #...#
        .....
        .....
        .....
        #...#
      TXT

      expect(runner.execute!(<<~TXT, part: 2)).to eq(1)
        .#...
        ....#
        .....
        #....
        ...#.
      TXT

      expect(runner.execute!(<<~TXT, part: 2)).to eq(1)
        ..#..
        .....
        #...#
        .....
        ..#..
      TXT

      expect(runner.execute!(<<~TXT, part: 2)).to eq(1)
        ....#..
        .......
        #......
        .......
        ......#
        .......
        ..#....
      TXT

      expect(runner.execute!(<<~TXT, part: 2)).to eq(6)
        #..#..#
        .......
        .......
        #..#..#
        .......
        .......
        #..#..#
      TXT

      expect(runner.execute!(<<~TXT, part: 2)).to eq(6)
        ..#....
        ....#..
        .#....#
        ...#...
        #....#.
        ..#....
        ....#..
      TXT

      expect(runner.execute!(<<~TXT, part: 2)).to eq(5)
        #.###
        .##.#
        ##.##
        .#.#.
        .##.#
      TXT

      expect(runner.execute!(<<~TXT, part: 2)).to eq(196)
        #######
        #######
        #######
        #######
        #######
        #######
        #######
      TXT
    end
  end
end
