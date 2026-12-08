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

  def count_squares(rotated: false)
    total_squares = 0
    all_coords = []
    len = map.length

    (len - 1).times do |y_idx|
      (len - 1).times do |x_idx|
        next unless map[y_idx][x_idx] == "#"

        # Check for all squares starting at x, y (map[y][x])

        if rotated
          for step in 1...(possible_rotated_squares(y_idx, x_idx)) do
            # total_squares += count_rotated_squares(y_idx, x_idx, step)
            coords = find_rotated_squares(y_idx, x_idx, step)
            all_coords.push(coords) if coords.is_a? Array
            
          end
        else
          for step in 1...(possible_squares(y_idx, x_idx)) do
            total_squares += 1 if is_square?(y_idx, x_idx, step)
          end
        end
      end
    end

    # puts all_coords.to_s

    total_squares = all_coords.uniq.length if rotated

    total_squares
  end

  private

  attr_reader :map

  def parse_map(input)
    input.split("\n").map(&:lstrip)
  end

  def possible_squares(y_idx, x_idx)
    map.length - [y_idx, x_idx].max
  end

  def is_square?(y_idx, x_idx, step)
    top_right = map[y_idx][x_idx + step] == "#"
    bot_left = map[y_idx + step][x_idx] == "#"
    bot_right = map[y_idx + step][x_idx + step] == "#"
    top_right && bot_left && bot_right
  end

  def possible_rotated_squares(y_idx, x_idx)
    possible_squares(y_idx, x_idx) || [y_idx, x_idx].max
  end

  def count_rotated_squares(y_idx, x_idx, step)
    # puts "checking x: #{x_idx} y: #{y_idx}"
    all_coords = []

    return is_square?(y_idx, x_idx, step) ? 1 : 0 if step == 1

    # (-step + 1)..step
    # (-2 -> 3) != (-3 -> 2)
    # (-3 -> 3) works for map w/ 5 but breaks other maps
    # for i in (-step)...step do
    # for i in (-step + 1)..step do
    for i in (-step)..step do # testing only #5
      # puts "    i: #{i}"
      next if [y_idx + i, y_idx, x_idx, x_idx - i].max + step >= map.length
      next if x_idx - i < 0
      # next if y_idx > y_idx + i

      # puts "tr = #{x_idx + step} #{y_idx + i} bl = #{x_idx - i} #{y_idx + step} br = #{x_idx + step - i} #{y_idx + step + i} "

      top_right = map[y_idx + i][x_idx + step] == "#"
      bot_left = map[y_idx + step][x_idx - i] == "#"
      bot_right = map[y_idx + step + i][x_idx + step - i] == "#"

      # puts "        x: #{x_idx + step} y: #{y_idx + i} = #{map[y_idx + i][x_idx + step]}"
      # puts "        x: #{x_idx - i} y: #{y_idx + step} = #{map[y_idx + step][x_idx - i]}"
      # puts "        x: #{x_idx + step - i} y: #{y_idx + step + i} = #{map[y_idx + step + i][x_idx + step - i]}"


      # count += 1 if top_right && bot_left && bot_right
      if top_right && bot_left && bot_right
        # count += 1
        # puts "step #{step} i #{i}"
        coords =  [[y_idx, x_idx], [y_idx + i, x_idx + step], [y_idx + step, x_idx - i], [y_idx + step + i, x_idx + step - i]].sort
        # puts coords.to_s
        all_coords.push(coords)
        puts "  Square found at step #{step} i #{i}: TL [#{x_idx}, #{y_idx}], TR [#{x_idx + step}, #{y_idx + i}], BL [#{x_idx - i}, #{y_idx + step}], BR [#{x_idx + step - i}, #{y_idx + step + i}]"
        # puts "    Negative i: TL [#{x_idx}, #{y_idx}], TR [#{x_idx + step}, #{y_idx - i}], BL [#{x_idx + i}, #{y_idx + step}], BR [#{x_idx + step + i}, #{y_idx + step - i}]"
      end
      break if step == 1 # prevents overcounting smallest squares

    end

    puts all_coords.uniq.to_s
    all_coords.uniq.length
  end

  def find_rotated_squares(y_idx, x_idx, step)
    # puts "checking x: #{x_idx} y: #{y_idx}"
    coords = []

    return is_square?(y_idx, x_idx, step) ? 1 : 0 if step == 1

    # (-step + 1)..step
    # (-2 -> 3) != (-3 -> 2)
    # (-3 -> 3) works for map w/ 5 but breaks other maps
    # for i in (-step)...step do
    # for i in (-step + 1)..step do
    for i in (-step)..step do # testing only #5
      # puts "    i: #{i}"
      next if [y_idx + i, y_idx, x_idx, x_idx - i].max + step >= map.length
      next if x_idx - i < 0
      # next if y_idx > y_idx + i

      # puts "tr = #{x_idx + step} #{y_idx + i} bl = #{x_idx - i} #{y_idx + step} br = #{x_idx + step - i} #{y_idx + step + i} "

      top_right = map[y_idx + i][x_idx + step] == "#"
      bot_left = map[y_idx + step][x_idx - i] == "#"
      bot_right = map[y_idx + step + i][x_idx + step - i] == "#"

      # puts "        x: #{x_idx + step} y: #{y_idx + i} = #{map[y_idx + i][x_idx + step]}"
      # puts "        x: #{x_idx - i} y: #{y_idx + step} = #{map[y_idx + step][x_idx - i]}"
      # puts "        x: #{x_idx + step - i} y: #{y_idx + step + i} = #{map[y_idx + step + i][x_idx + step - i]}"


      # count += 1 if top_right && bot_left && bot_right
      if top_right && bot_left && bot_right
        # count += 1
        # puts "step #{step} i #{i}"
        coords <<  [[y_idx, x_idx], [y_idx + i, x_idx + step], [y_idx + step, x_idx - i], [y_idx + step + i, x_idx + step - i]].sort
        # puts coords.to_s
        # puts "  Square found at step #{step} i #{i}: TL [#{x_idx}, #{y_idx}], TR [#{x_idx + step}, #{y_idx + i}], BL [#{x_idx - i}, #{y_idx + step}], BR [#{x_idx + step - i}, #{y_idx + step + i}]"
        # puts "    Negative i: TL [#{x_idx}, #{y_idx}], TR [#{x_idx + step}, #{y_idx - i}], BL [#{x_idx + i}, #{y_idx + step}], BR [#{x_idx + step + i}, #{y_idx + step - i}]"
      end
      break if step == 1 # prevents overcounting smallest squares

    end

    coords.empty? ? nil : coords
  end
end

class Day3Part1
  def initialize(input)
    @map = parse_map(input)
  end

  def count_squares
    total_squares = 0
    len = map.length

    (len - 1).times do |y_idx|
      (len - 1).times do |x_idx|
        next unless map[y_idx][x_idx] == "#"

        # Check for all squares starting at x, y (map[y][x])
        for step in 1...(possible_squares(y_idx, x_idx)) do
          total_squares += 1 if is_square?(y_idx, x_idx, step)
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

  def possible_squares(y_idx, x_idx)
    map.length - [y_idx, x_idx].max
  end

  def is_square?(y_idx, x_idx, step)
    top_right = map[y_idx][x_idx + step] == "#"
    bot_left = map[y_idx + step][x_idx] == "#"
    bot_right = map[y_idx + step][x_idx + step] == "#"
    top_right && bot_left && bot_right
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
      result = Day3Part1.new(map).count_squares
      puts "Map ##{i} for count #{count} found #{result} squares" if result != count
    end
  end

  puts "Completed tests"
end

class Day3Part2
  def initialize(input)
    @map = parse_map(input)
  end

  def count_squares
    square_coords = []
    len = map.length

    (len - 1).times do |y|
      (len - 1).times do |x|
        # Check for all squares starting at x, y (map[y][x])
        for step in 1...(possible_sizes(y_idx, x_idx)) do
          square_coords << squares(y_idx, x_idx, step)
        end
      end
    end


    return square_coords.uniq.length
  end

  private

  attr_reader :map

  def parse_map(input)
    input.split("\n").map(&:lstrip)
  end

  def possible_sizes(y_idx, x_idx)
    map.length - [y_idx, x_idx].max
  end
end



def day3_part2_tests
  map11 = "#...#
          .....
          .....
          .....
          #...#"
  map12 = ".#...
          ....#
          .....
          #....
          ...#."
  map13 = "..#..
          .....
          #...#
          .....
          ..#.."
  map14 = "....#..
          .......
          #......
          .......
          ......#
          .......
          ..#...."
  map61 = "#..#..#
          .......
          .......
          #..#..#
          .......
          .......
          #..#..#"
  map62 = "..#....
          ....#..
          .#....#
          ...#...
          #....#.
          ..#....
          ....#.."
  map5 = "#.###
          .##.#
          ##.##
          .#.#.
          .##.#"
  map196 = "#######
            #######
            #######
            #######
            #######
            #######
            #######"

  maps_to_total_squares = {
    # 1 => [map13],
    1 => [map11, map12, map13, map14],
    6 => [map61, map62],
    5 => [map5],
    196 => [map196]
  }

  maps_to_total_squares.each do |count, map_array|
    map_array.each_with_index do |map, i|
      result = Day3.new(map).count_squares(rotated: true)
      # puts "Map ##{i} for count #{count} found #{result} squares" if result != count
      puts "Map ##{i} for count #{count} found #{result} squares#{result == count ? "." : "!!!!!!!"}"
    end
  end
end

# day3_part1_tests
# puts Day3.new(File.read('day3.txt')).count_squares
