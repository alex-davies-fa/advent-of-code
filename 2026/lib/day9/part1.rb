require 'csv'
require 'pp'

module Day9
  class Part1
    DOWN = [1,0]
    UP = [-1,0]
    RIGHT = [0,1]
    LEFT = [0,-1]

    DIRS = [UP,DOWN,LEFT,RIGHT]

    CONNS = {
      "F" => [RIGHT,DOWN],
      "7" => [LEFT,DOWN],
      "L" =>[UP,RIGHT],
      "J" => [UP,LEFT],
      "|" => [UP,DOWN],
      "-" => [LEFT,RIGHT],
    }

    COSTS = {
      "|" => 2,
      "-" => 3,
      "F" => 5,
      "7" => 7,
      "L" => 11,
      "J" => 13,
    }

    CONN_TYPE = CONNS.map { |k,v| [Set.new(v),k] }.to_h

    def run(input_file)
       spaces, nodes = parse_inpuut(input_file)
       
      cost = 0

       loop do
        changed = false
        spaces.each do |pos|
          conns = DIRS.map { add(pos,_1) }
          mandatory = conns.select { |c| nodes[c]&.include?(pos) }
          optional = conns.select { |c| spaces.include?(c) }
          possible = mandatory.length == 2 ? mandatory : mandatory + optional
          if possible.length == 2
            nodes[pos] = possible
            spaces.delete(pos)
            changed = true
          end
        end

        print_board(nodes)

        break unless changed
       end

       puts

       nodes.sum { |pos, edges| COSTS[conn_type(pos,edges)] * cost_factor(pos) }
    end

    def conn_type(pos, conns)
      edges = conns.map { sub(_1,pos) }
      CONN_TYPE[Set.new(edges)]
    end

    def cost_factor(pos)
      y,x = pos
      1 + y + 1000*x
    end

    def print_board(nodes)
      max_y = nodes.keys.map(&:first).max
      max_x = nodes.keys.map(&:last).max

      (0..max_y).each do |y|
        row = ""
        (0..max_x).each do |x|
          pos = [y,x]
          if edges = nodes[pos]
            row << conn_type(pos, edges)
          else
            row << "."
          end
        end
        puts row
      end
      puts
    end

    def parse_inpuut(lines)
      lines = File.read(lines).split

      spaces = Set.new
      nodes = {}

      lines.each_with_index do |line, y|
        line.chars.each_with_index do |c,x|
          pos = [y,x]
          case c
          when "#"
            next
          when "."
            spaces << pos
          else
            conns = CONNS[c]
            nodes[pos] = conns.map { add(pos,_1) }
          end
        end
      end

      [spaces, nodes]
    end

    def add(a,b)
      [a[0]+b[0],a[1]+b[1]]
    end

    def sub(a,b)
      [a[0]-b[0],a[1]-b[1]]
    end
  end
end
