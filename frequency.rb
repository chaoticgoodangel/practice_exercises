# Determine the most frequently used ____ in a ____

def input_to_array(input)
  return input if input.is_a? Array

  input = File.readable?(input) ? File.read(input) : input
  input.split if input.is_a? String
end

def sanitize_input(input, regex=/[\W]/)
  input.map { |word| 
    word = word.gsub(regex, '')
    word = word.empty? ? nil : word
  }.compact
end

def frequency(input)
  {}.tap do |word_count|
    input.each do |word|
      word_count[word] ||= 0
      word_count[word] += 1
    end
  end
end

def frequency_sort(input, highest=true)
  # input = input_to_array(input)
  # input = sanitize_input(input)
  input = sanitize_input(input_to_array(input))
  word_count = frequency(input)

  sorted = word_count.keys.sort { |a,b| 
    highest ? word_count[b] <=> word_count[a] : word_count[a] <=> word_count[b]
  }

  sorted.map { |word| word + ": " + word_count[word].to_s }
end

str = "words word-s word? word!! ! I love? to write. to write write write write type words-"

puts frequency_sort(str).to_s
puts frequency_sort(str, false).to_s
