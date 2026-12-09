class Node
  attr_accessor :val, :prev_node, :next_node

  def initialize(val:, prev_node:, next_node:)
    @val = val
    @prev_node = prev_node
    @next_node = next_node
  end
end

class DoublyLinkedList
  def initialize
    @head = nil
    @tail = nil
  end

  def get_list
    node = @head
    list = []
    while node
      list << node.val
      node = node.next_node
    end
    list.join( " -> ")
  end

  def front
    @head.nil? ? "nil" : @head.val
  end

  def back
    @tail.nil? ? "nil" : @tail.val
  end

  def push_front(val)
    node = Node.new(val: val, prev_node: nil, next_node: @head)
    @head.prev_node = node if @head
    @head = node
    @tail = node unless @tail
  end

  def push_back(val)
    node = Node.new(val: val, prev_node: @tail, next_node: nil)
    @tail.next_node = node if @tail
    @tail = node
    @head = node unless @head
  end

  def insert_at(i, val)
    return push_front(val) if i == 0

    node = find_index(i)
    return "error" unless node.is_a?(Node)
    new_node = Node.new(val: val, prev_node: node.prev_node, next_node: node)
    node.prev_node.next_node = new_node
    node.prev_node = new_node
  end

  # remove_at(i): Remove the element at index i (0-based).
  def remove_at(i)
    node = find_index(i)
    return "error" unless node
    unless node.prev_node
      @head = node.next_node
    else
      node.prev_node.next_node = node.next_node
    end

    unless node.next_node
      @tail = node.prev_node
    else
      node.next_node.prev_node = node.prev_node
    end
  end

  # find(x): Return the index of the first occurrence of x; return -1 if not found.
  def find(val)
    node = @head
    idx = 0
    while node
      return idx if node.val == val
      idx += 1
      node = node.next_node
    end
    -1
  end

  def reverse
    node = @head
    while node
      old_prev = node.prev_node
      old_next = node.next_node
      node.next_node = old_prev
      node.prev_node = old_next

      node = node.prev_node
    end

    old_head = @head
    @head = @tail
    @tail = old_head
  end

  private

  def find_index(i)
    return "error: must be int" unless i.is_a?(Integer)

    node = @head
    i.times do
      node = node.next_node
      return unless node
    end
    node
  end
end

def doubly_linked_tests
  list = DoublyLinkedList.new
  # puts "Nil: #{list.get_list || "nil"}"
  list.push_front(1)
  list.push_front(2)
  list.push_back(3)
  # puts "2, 1, 3: #{list.get_list}"

  list.insert_at(0, 5)
  # puts "5, 2, 1, 3: #{list.get_list}"

  list.insert_at(25, 3)
  # puts "Error, so 5, 2, 1, 3: #{list.get_list}"

  list.insert_at(23.23, 2)
  # puts "Error, so 5, 2, 1, 3: #{list.get_list}"

  list.insert_at(1, 6)
  # puts "5, 6, 2, 1, 3: #{list.get_list}"

  list.insert_at(3, 7)
  puts "5, 6, 2, 7, 1, 3:   #{list.get_list}"

  list.remove_at(2)
  puts "5, 6, 7, 1, 3:      #{list.get_list}"

  list.remove_at(5)
  puts "Error/no change:    #{list.get_list}"

  list.remove_at(0)
  puts "6, 7, 1, 3:         #{list.get_list}"

  puts list.find(5)
  puts list.find(6)
  puts list.find(7)
  puts list.find(1)
  puts list.find(3)

  list.push_back("ope")
  puts list.find("ope")

  puts "Front: #{list.front}"
  puts "Back: #{list.back}"

  list.reverse
  puts list.get_list
end

class CircularReferences
  # Given the number of nodes n (with ids 0 to n - 1) and a list edges, where edges[i] = [u, v] indicates 
  # that node u directly references node v, return true if the structure contains any circular reference, 
  # otherwise return false.

  def test
    n = 5,
    edges = [
      [0,1],
      [1,2],
      [2,3],
      [3,4],
      [4,2],
      [2,0],
      [2,5]
    ]

    map = build_map(n, edges)
    print_map(map)

    puts find_circular_refs(map, 0)
    puts find_circular_refs_with_branches(map)
  end


  def build_map(n, edges)
    nodes = {}
    edges.each do |edge|
      nodes[edge[0]] ||= []
      nodes[edge[0]] << edge[1]
    end

    nodes
  end

  def print_map(map)
    map.each do |k, children|
      puts "Node #{k}: Children = #{children.join(",")}"
    end
  end

  def find_circular_refs(map, node, visited = [])
    return true if visited.include?(map[node])
    visited << map[node]
    map[node].each do |child|
      found = find_circular_refs(map, child, visited)
      return found if found
    end if map[node]
    return false
  end

  def find_circular_refs_with_branches(map)
    map.each do |node, children|
      found = find_circular_refs(map, node)
      return found if found
    end
    return false
  end
end
