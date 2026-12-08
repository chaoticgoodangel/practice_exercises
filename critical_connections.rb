# Given a network of servers and their connections, find all critical connections that would disconnect the 
# network if removed. A connection is critical if removing it would split the network into two or more 
# disconnected components.

# Example 1:

# Input: 
# {"n":4,"connections":[[0,1],[1,2],[2,0],[1,3]]}
# Output: 
# [[1,3]]

# Example 2:

# Input: 
# {"n":5,"connections":[[0,1],[1,2],[2,3],[3,4]]}
# Output: 
# [[3,4],[2,3],[1,2],[0,1]]

# Constraints:
#     1 <= n <= 10^5
#     1 <= connections.length <= 10^5
#     connections[i][0] != connections[i][1]
#     No repeated connections

def build_map(connections)
  map = {}
  connections.each do |connection|
    map[connection[0]] ||= []
    map[connection[0]] << connection
    map[connection[1]] ||= []
    map[connection[1]] << connection
  end
  map
end

def find_critical_map(n, connections)
  map = build_map(connections)

  puts "map: #{map.to_s}"

  critical = []
  map.each do |node, links|
    if node == 0 || node == n - 1
      if links.length == 1
        critical << links[0]
      end
    else
      if links.length == 2
        critical.concat(links[0..1])
      end
    end
  end

  critical.uniq
end

puts find_critical_map(4, [[0,1],[1,2],[2,0],[1,3]]).to_s
puts find_critical_map(5, [[0,1],[1,2],[2,3],[3,4]]).to_s


def circular_connections(n, connections)
  map = build_map(connections)
  map.each do |node, links|
    if links.length > 2
      return true
    end
  end
  return false
end

puts circular_connections(5, [
  [0,1],
  [0,2],
  [1,3],
  [2,4]
])

puts circular_connections(4, [
  [0,1],
  [1,2],
  [2,3],
  [3,1]
])