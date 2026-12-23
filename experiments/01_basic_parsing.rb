# frozen_string_literal: true

require "prism"

source = <<~RUBY
  x = 10
  y = 20

  result = x + y
RUBY

result = Prism.parse(source)

puts "AST LAB"
puts "Experiment 01 - Basic Parsing"
puts "=" * 60

puts "\nSource code:"
puts source

puts "\nParsing sucessfull: #{result.success?}"

puts "\nAbstract Syntax Tree:"
puts result.value.inspect