require 'csv'
require 'pp'

module Day1
  class Part2
    def run(input_file)
      nums = File.readlines(input_file).map(&:to_i)
      least_common = nums.tally.min_by(3) { |id,count| count }.map(&:first)
      least_common.inject(1, &:*)
    end
  end
end
