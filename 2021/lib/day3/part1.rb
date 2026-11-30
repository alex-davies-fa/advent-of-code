require 'csv'
require 'pp'

module Day3
  class Part1
    def run(input_file)
      lines = File.readlines(input_file)
      vals = lines.map { |l| l.chomp.chars.map(&:to_i) }
      vals_t = vals.transpose

      gamma = ""
      epsilon = ""
      vals_t.each do |digits|
        g = digits.tally.max_by{|k,v| v}[0]
        gamma << g.to_s
        epsilon << (1-g).to_s
      end

      gamma.to_i(2) * epsilon.to_i(2)
    end
  end
end
