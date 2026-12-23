# frozen_string_literal: true

require "prism"

source = <<~RUBY
  class ApplicationService
  end

  class ShipmentService < ApplicationService
    def create
      puts "Creating shipment"
    end
  end

  class PricingService < ApplicationService
    def calculate
      100
    end
  end
RUBY

class ClassExtractor < Prism::Visitor
  attr_reader :classes

  def initialize
    @classes = []
  end

  def visit_class_node(node)
    @classes << {
      name: node.constant_path.slice,
      superclass: node.superclass&.slice,
      start_line: node.location.start_line,
      end_line: node.location.end_line
    }
    
    super
  end
end

result = Prism.parse(source)

extractor = ClassExtractor.new
extractor.visit(result.value)

puts "AST LAB"
puts "Experiment 03 - Class Extraction"
puts "=" * 60

extractor.classes.each do |klass|
  puts "\nClass: #{klass[:name]}"
  puts "Superclass: #{klass[:superclass] || 'None declared.'}"
  puts "Start line: #{klass[:start_line]}"
  puts "End line: #{klass[:end_line]}"
end