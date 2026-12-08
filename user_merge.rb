# Given a list of accounts where each element contains a name 
# followed by email addresses, merge all accounts that share 
# common emails. Each account belongs to one person, identified 
# by their name and email addresses. Two accounts should be 
# merged if they share at least one email address.

# Example 1:

# Input: 
# {"accounts":[
#    ["John","johnsmith@mail.com","john_newyork@mail.com"],
#    ["John","johnsmith@mail.com","john_chicago@mail.com"],
#    ["Mary","mary@mail.com"]
# ]}
# Output: 
# [
#    ["John","john_chicago@mail.com","john_newyork@mail.com","johnsmith@mail.com"],
#    ["Mary","mary@mail.com"]
# ]

# Example 2:

# Input: 
# {"accounts":[
#   ["Gabe","gabe@example.com","gabe.work@example.com"],
#   ["Alex","alex@example.com"],
#   ["Gabe","gabe.work@example.com","gabe.personal@example.com"]
# ]}
# Output: 
# [
#   ["Alex","alex@example.com"],
#   ["Gabe","gabe.personal@example.com","gabe.work@example.com","gabe@example.com"]
# ]

# Constraints:
#     1 <= accounts.length <= 1000
#     2 <= accounts[i].length <= 10
#     1 <= accounts[i][j].length <= 30
#     accounts[i][0] is a name
#     All emails are unique across all accounts
#     All emails consist of lowercase English letters

def account_merger(accounts)
  email_hash = {}
  matches = {}

  accounts = accounts[:"accounts"]

  accounts.each_with_index do |account, idx|
    account[1..].each do |email|
      existing_account = email_hash[email]
      if existing_account
        matches[existing_account] ||= []
        matches[existing_account] << idx
      else
        email_hash[email] = idx
      end
    end
  end


  merged_accounts = []

  found_matches = matches.flatten.flatten


  accounts.each_with_index do |account, idx|
    unless found_matches.include?(idx)
      merged_accounts << account
    end
  end


  matches.each do |original, match_array|
    orig_name = accounts[original][0]
    orig_emails = accounts[original][1..]
    new_emails = []
    match_array.each do |match_idx|
      new_emails.concat(accounts[match_idx][1..])
    end
    merged_accounts << [orig_name].concat(orig_emails, new_emails).uniq
  end

  merged_accounts
end

puts account_merger(
  {"accounts":[
    ["John","johnsmith@mail.com","john_newyork@mail.com"],
    ["John","johnsmith@mail.com","john_chicago@mail.com"],
    ["Mary","mary@mail.com"]
  ]}
).to_s

puts account_merger({"accounts":[
  ["Gabe","gabe@example.com","gabe.work@example.com"],
  ["Alex","alex@example.com"],
  ["Gabe","gabe.work@example.com","gabe.personal@example.com"]
]}).to_s