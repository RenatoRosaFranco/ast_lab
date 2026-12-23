# frozen_string_literal: true

require "prism"

source = <<~RUBY
  class Calculator
    def sum(a, b)
      a + b
    end
  end
RUBY

def walk(node, depth=0)
  return unless node

  indentation = " " * depth
  node_type = node.class.name.split("::").last

  puts "#{indentation}#{node_type}"

  node.compact_child_nodes.each do |child|
    walk(child, depth + 1)
  end
end

result  = Prism.parse(source)

puts "AST LAB"
puts "Experiment 02 - Node Inspection"
puts "=" * 60

walk(result.value)