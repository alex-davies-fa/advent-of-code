require 'csv'
require 'pp'

module Day2
  class Part2
    def run(input_file)
      cols = "roygbv".chars
      program = File.read(input_file).chomp.chars

      order = cols.rotate.each_with_index.to_h
      sorted_program = program.sort_by { -1 * order[_1] }

      dist(sorted_program, cols)
    end

    def dist(program, cols)
      program.inject(0) do |dist,inst|
        loop do
          dist += 1
          break if inst == cols[dist % cols.length]
        end
        dist
      end
    end
  end
end
