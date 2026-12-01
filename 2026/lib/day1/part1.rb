require 'csv'
require 'pp'

module Day1
  class Part1
    def run(input_file)
      nums = File.readlines(input_file).map(&:to_i)
      most_common = nums.tally.max_by(3) { |id,count| count }.map(&:first)
      most_common.inject(1, &:*)
    end
  end
end
