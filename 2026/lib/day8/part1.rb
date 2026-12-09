require 'csv'
require 'pp'

module Day8
  class Part1
    def run(input_file)
      input = File.readlines(input_file)
      seed, start, length = input.map { _1.split.last }.each_with_index.map { _2 == 0 ? _1 : _1.to_i }

      string = seed
      i = 1
      while string.length < start + length
        string << string[i-1...(i-1)+i].reverse
        i += 1
      end

      string[start-1...start-1+length]
    end
  end
end
