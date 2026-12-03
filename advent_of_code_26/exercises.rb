def parse_input_to_array(filename)
  File.read(filename).split("\n")
end

def day1
  ids = parse_input_to_array("day1.txt")
  id_hash = {}

  ids.each do |id|
      id_hash[id] ||= 0
      id_hash[id] += 1
  end

  counts = {}
  id_hash.each do |id, count|
      counts[count] ||= []
      counts[count] << id
  end

  highest_counts = counts.keys.sort

  winners = []
  highest_counts.each do |high_count|
      counts[high_count].each do |id|
          winners << id
          if winners.length == 3
              break
          end
      end
  end

  winners[0].to_i * winners[1].to_i * winners[2].to_i
end

class Day2
  def initialize(path)
    @path = path
    @scores = set_scores
    @puzzle_input = File.read("day2.txt")
  end

  def program_distance(program: puzzle_input, longest: false)
    program = longest ? longest_program(program) : program.split("")
    total_distance = 0
    start = "r"

    program.each do |step|
      total_distance += step_distance(start, step)
      start = step
    end

    total_distance
  end

  private

  attr_reader :path, :scores, :puzzle_input

  def set_scores
    {}.tap do |scores|
      path.split("").each_with_index do |s, i|
        scores[s] = i == 0 ? path.length : i
      end
    end
  end

  def step_distance(start, step)
    diff = (scores[step] - scores[start]) % path.length
    diff == 0 ? path.length : diff
  end

  def longest_program(program)
    program.split("").sort { |a,b| scores[b] <=> scores[a] }
  end
end

def day2_tests
  day2 = Day2.new("roygbv")
  puts day2.program_distance(program: "roygbv")
  puts day2.program_distance(program: "vbgyor")
  puts day2.program_distance(program: "vvvvvv")
  puts day2.program_distance

  puts day2.program_distance(program: "vrvbvg", longest: true)
  puts day2.program_distance(program: "rvrvbvg", longest: true)
  puts day2.program_distance(program: "groovyyoyo", longest: true)
  puts day2.program_distance(program: "roygbvroygbvroygbv", longest: true)
  puts day2.program_distance(longest: true)
end

class Day3
  def initialize(input)
    @map = parse_map(input)
  end

  def count_squares
    total_squares = 0
    len = map.length

    (len - 1).times do |y_idx|
      (len - 1).times do |x_idx|
        next unless map[y_idx][x_idx] == "#"

        # puts "checking x: #{x_idx} y: #{y_idx}"

        # Check for all squares starting at x, y (map[y][x])

        # [0, 0] has 4 possible squares on a 5 len grid
        # [4, 4] has 0 possible squares on a 5 len grid
        # [3, 3] has 1 possible square
        # [3, 1] has 1 possible square; [1, 3] has 1 possible square
        possible_checks = len - [y_idx, x_idx].max - 1
        # puts "  possible_checks: #{possible_checks}"

        for step in 1..(possible_checks) do
          # puts "  Step #{step}"
          top_right = map[y_idx][x_idx + step] == "#"
          bot_left = map[y_idx + step][x_idx] == "#"
          bot_right = map[y_idx + step][x_idx + step] == "#"

          # puts "      x: #{x_idx + step} y: #{y_idx} = #{map[y_idx][x_idx + step]}"
          # puts "      x: #{x_idx + step} y: #{y_idx + step} = #{map[y_idx + step][x_idx + step]}"
          # puts "      x: #{x_idx} y: #{y_idx + step} = #{map[y_idx + step][x_idx]}"

          if top_right && bot_left && bot_right
            total_squares += 1 
          end
        end
      end
    end

    total_squares
  end

  private

  attr_reader :map

  def parse_map(input)
    input.split("\n").map(&:lstrip)
  end
end

def day3_part1_tests
  map11 = "#...#
          .....
          .....
          .....
          #...#"
  map12 = ".#..#
          .....
          .....
          .#..#
          ....."
  map13 = ".....
          .....
          .##..
          .##..
          ....."
  map14 = "#.###
          .##.#
          ##.##
          .#.#.
          .##.#"

  map21 = "#..#
          .##.
          .##.
          #..#"
  map22 = "#...#
          .....
          ..#.#
          .....
          #.#.#"
  map23 = "#...#..
            .......
            ..#...#
            .......
            #...#..
            .......
            ..#...#"
  map24 = ".##..
          .##.#
          .....
          #.##.
          ..##."
  map5 = "#.#.#
          .....
          #.#.#
          .....
          #.#.#"
  map30 = "#####
          #####
          #####
          #####
          #####"
  maps_to_total_squares = {
    1 => [map11, map12, map13, map14],
    2 => [map21, map22, map23, map24],
    5 => [map5],
    30 => [map30]
  }

  maps_to_total_squares.each do |count, map_array|
    map_array.each_with_index do |map, i|
      result = Day3.new(map).count_squares
      puts "Map ##{i} for count #{count} found #{result} squares" if result != count
      # puts "Map ##{i} for count #{count} found #{result} squares#{result == count ? "." : "!!!!!!!"}"
    end
  end

  puts "Completed tests"
end

def day3_part2_tests

end

# day3_part1_tests
puts Day3.new(File.read('day3.txt')).count_squares