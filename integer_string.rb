# Convert a non-negative integer to its English words representation.

# Example 1:

# Input: 
# {"num":123}
# Output: 
# "One Hundred Twenty Three"

# Example 2:

# Input: 
# {"num":12345}
# Output: 
# "Twelve Thousand Three Hundred Forty Five"

# Constraints:

#     0 <= num <= 2^31 - 1     # -> 10 digit max

class Solution
  attr_reader :dict

  def initialize
    @dict = {
        "0": "Zero",
        "1": "One",
        "2": "Two",
        "3": "Three",
        "4": "Four",
        "5": "Five",
        "6": "Six",
        "7": "Seven",
        "8": "Eight",
        "9": "Nine",
        "10": "Ten",
        "11": "Eleven",
        "12": "Twelve",
        "13": "Thirteen",
        "14": "Fourteen",
        "15": "Fifteen",
        "16": "Sixteen",
        "17": "Seventeen",
        "18": "Eighteen",
        "19": "Nineteen",
        "20": "Twenty",
        "30": "Thirty",
        "40": "Forty",
        "50": "Fifty",
        "60": "Sixty",
        "70": "Seventy",
        "80": "Eighty",
        "90": "Ninety"
    }
  end

  def number_to_words(num)
    if num < 10**2
      if dict[key(num)]
        return dict[key(num)]
      else 
        tens = num / 10
        return dict[key(tens * 10)] + " " + dict[key(num % 10)]
      end
    end

    if num < 10**3
      hundreds = dict[key(num / 100)]
      tens = num % 100 > 0 ? " " + number_to_words(num % 100) : ""
      return hundreds + " Hundred" + tens
    end

    if num < 10**6
      thousands = number_to_words(num / 1000)
      hundreds = num % 1000 > 0 ? " " + number_to_words(num % 1000) : ""
      return thousands + " Thousand" + hundreds
    end

    if num < 10**9
      millions = number_to_words(num / 1000000)
      thousands = num % 1000000 > 0 ? " " + number_to_words(num % 1000000) : ""
      return millions + " Million" + thousands
    end

    if num < 10**12
      billions = number_to_words(num / 1000000000)
      millions = num % 1000000000 > 0 ? " " + number_to_words(num % 1000000000) : ""
      return billions + " Billion" + millions
    end

    return ":("
  end

  def key(num)
    num.to_s.to_sym
  end
end

sol = Solution.new
puts "0 " + sol.number_to_words(0)
puts "5 " + sol.number_to_words(5)
puts "12 " + sol.number_to_words(12)
puts "50 " + sol.number_to_words(50)
puts "35 " + sol.number_to_words(35)
puts "345 " + sol.number_to_words(345)
puts "900 " + sol.number_to_words(900)
puts "999 " + sol.number_to_words(999)
puts "1000 " + sol.number_to_words(1000)
puts "2100 " + sol.number_to_words(2100)
puts "10025 " + sol.number_to_words(10025)
puts "999025 " + sol.number_to_words(999025)
puts "23923 " + sol.number_to_words(23923)
puts "3928393023 " + sol.number_to_words(3928393023)
puts "302938402 " + sol.number_to_words(302938402)
puts "23333923 " + sol.number_to_words(23333923)
