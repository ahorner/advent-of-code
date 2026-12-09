require "spec_helper"

RSpec.describe "Day 9: Peaceful Parlor" do
  let(:runner) { Runner.new("2026/09") }

  describe "Part One" do
    let(:solution) { runner.execute!(input, part: 1) }

    it "computes the microseconds needed to print a partially-repaired mainboard" do
      expect(runner.execute!(<<~TXT, part: 1)).to eq(290521)
        ...#..
        ......
        F...F.
        L..7..
        ......
        ...#..
      TXT

      expect(runner.execute!(<<~TXT, part: 1)).to eq(50104)
        F-7
        |#|
        L-J
      TXT

      expect(runner.execute!(<<~TXT, part: 1)).to eq(1853455)
        ..........
        .|.F..|...
        ..|....-..
        ...L.F-..J
        L...#...-.
        .....-...|
        ..7#L..|..
        |.........
        ..||..-.-.
        ..........
      TXT
    end
  end

  describe "Part Two" do
    it "computes the microseconds needed to print a fully-repaired mainboard" do
      expect(runner.execute!(<<~TXT, part: 2)).to eq(662985)
        ...#..
        ......
        F...F.
        L..7..
        ......
        ...#..
      TXT

      expect(runner.execute!(<<~TXT, part: 2)).to eq(2663193)
        ..........
        .|.F..|...
        ..|....-..
        ...L.F-..J
        L...#...-.
        .....-...|
        ..7#L..|..
        |.........
        ..||..-.-.
        ..........
      TXT
    end
  end
end
