require 'csv'
require 'pp'

module Day7
  class Part1

    Node = Struct.new(:id, :children, :type, :param,  keyword_init: true)

    def run(input_file)
      input = parse_input(input_file)

      positions = {}

      while(!positions["SHOVEL"])
         node = input.find { |n| n.children.all? { positions.include?(_1) } }
         positions[node.id] = apply(node, positions)
         input.delete(node)
      end

      positions["SHOVEL"].join(",")
    end

    def apply(node, positions)
      case node.type
      when "at"
        node.param
      when "from"
        add(positions[node.children.first],node.param)
      when "between"
        a,b = node.children.map { positions[_1] }
        add(a,b).map { _1 / 2 }
      end
    end

    def add(a,b)
      [a[0]+b[0],a[1]+b[1]]
    end

    def parse_input(input_file)
      lines = File.readlines(input_file).map(&:chomp).map(&:split)

      lines.map do |words|
        case
        when words[2] == "at"
          Node.new(id: words[0], type: "at", children: [], param: words[3].split(",").map(&:to_i))
        when words[3] == "from"
          Node.new(id: words[0], type: "from", children: [words[4]], param: words[2].split(",").map(&:to_i))
        when words[2] == "between"
          Node.new(id: words[0], type: "between", children: [words[3],words[5]])
        end
      end
    end
  end
end
