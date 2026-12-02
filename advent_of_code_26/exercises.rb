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
