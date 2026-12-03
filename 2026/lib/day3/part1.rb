require 'csv'
require 'pp'

module Day3
  class Part1
    def run(input_file)
      lines = File.read(input_file).split.map(&:chars)
      h = lines.length
      w = lines.first.length
      n = [w,h].max

      map = map(lines)

      map.keys.sum do |r,c|
        squares_at(r,c,map,n)
      end
    end

    def squares_at(r,c,map,n)
        (1..n).count do |s|
            map[[r+s,c]] && map[[r,c+s]] && map[[r+s,c+s]]
        end
    end

    def map(lines)
      map = {}
      lines.each_with_index do |chars, r|
        chars.each_with_index do |char, c|
          map[[r,c]] = true if char == "#"
        end
      end

      map
    end
  end
end
