require 'csv'
require 'pp'
require 'set'

module Day6
  class Part1
    def run(input_file)
      graph = parse_input(File.read(input_file).split) 

      while graph.length > 1
        to_remove = []
        graph.each do |root, conns|
          to_remove << root if conns.length < 4
        end
        
        to_remove.each do |n|
          graph.delete(n)
          graph.each do |root, conns|
            conns.delete(n)
          end
        end
      end

      graph.keys.first
    end

    def parse_input(lines)
      graph = Hash.new { |h,k| h[k] = Set.new }

      lines.each do |line|
        root, conns = line.split("-")
        root = root.to_i
        conns.split(",").map(&:to_i).each do |c|
          graph[root] << c
          graph[c] << root
        end
      end

      graph
    end
  end
end
