require 'csv'
require 'pp'
require 'set'

module Day6
  class Part2
    def run(input_file)
      graph = parse_input(File.read(input_file).split) 

      rings = rings(graph)

      positions = {}
      rings.reverse!

      centre = rings.shift.first
      positions[centre] = [0,0]

      starter = centre

      # pp centre
      # pp graph
      # pp graph[starter]

      rings.each_with_index do |ring, i|
        side_length = 2*i + 3
        
        starter = ring.find { graph[starter].include?(_1) }
       pp starter
      end

      nil
    end

    def rings(graph)
      graph = graph.map { |k,v| [k,v.dup] }.to_h
      rings = []

      while !graph.empty?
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

        rings << Set.new(to_remove)
      end

      rings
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
