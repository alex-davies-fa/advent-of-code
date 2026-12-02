require 'csv'
require 'pp'

module Day2
  class Part1
    def run(input_file)
      cols = "roygbv".chars
      program = File.read(input_file).chomp.chars

      dist(program, cols)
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
