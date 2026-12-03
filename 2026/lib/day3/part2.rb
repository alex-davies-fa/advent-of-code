require 'csv'
require 'pp'

module Day3
  class Part2
    def run(input_file)
      lines = File.read(input_file).split.map(&:chars)
      h = lines.length
      w = lines.first.length
      n = [w,h].max

      map = map(lines)

      map.keys.sum do |r,c|
        squares_at([r,c],map,n)
      end
    end

    def squares_at(p,map,n)
      count = 0
      (1..n).count do |dr|
        (0..n).each do |dc|
          leg1 = [dr,dc]
          leg2 = [dc,-dr]
          p1 = add(p,leg1)
          p2 = add(p,leg2)
          p3 = add(add(p,leg1),leg2)
          count += 1 if map[p1] && map[p2] && map[p3]
        end
      end
      count
    end

    def add(a,b)
      [a[0]+b[0],a[1]+b[1]]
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
