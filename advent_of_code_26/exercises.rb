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

class Day4
  def self.total_instructions(input)
    total = 0
    input.each do |line|
      line_min = min_line_instructions(line)
      puts "#{line_min}: #{line}"
      total += line_min
    end

    puts total
  end

  def self.min_line_instructions(line)
    (line.length - 1).times do |i|
      new_str = line[0..i] * (line.length.to_f / (i + 1)).ceil
      # return i + 1 if new_str[0...line.length] == line # how to do it without '?'
      return i + 1 if easy_mode_pattern_matches(new_str, line)
    end

    line.length
  end

  def self.easy_mode_pattern_matches(new_str, line)
    # new_str.gsub('?', '.')
    # line.match?(new_str)

    # easy version. allows ? to be copied.
    line.length.times do |i|
      return false unless line[i] == "?" || new_str[i] == "?" || line[i] == new_str[i]
    end

    true
  end

  def self.pattern_matches(new_str, line)

  end
end

def day4_tests
  line1 = "rgbrgbrgbr"
  line2 = "?rv"
  line3 = "o??v???y"
  line4 = "??bg?v??"
  line5 = "??b?????"
  line6 = "???"

  input = [line1, line2, line3, line4, line5, line6]

  Day4.total_instructions(input)
end

day4_tests