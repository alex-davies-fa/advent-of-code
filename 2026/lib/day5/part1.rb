require 'csv'
require 'pp'

module Day5
  class Part1
    def run(input_file)
      input = File.read(input_file)
      buttons = parse_input(input)
      

      presses = (0..3).inject([]) do |a,n|
        a + buttons.repeated_permutation(n).to_a
      end

      presses.map { |bs| apply_all(bs) }.uniq.sum
    end

    def apply_all(buttons)
      buttons.inject(0) { |val, b| apply_button(b,val) }
    end

    def apply_button(button, val)
      case button
      in ["oct"]
        val.to_s(8).to_i
      in ["bksp"]
        val < 10 ? 0 : val / 10
      in ["/", a]
        val / a
      in ["*", a]
        val * a
      in ["->", a, b]
        val.to_s.gsub(a.to_s,b.to_s).to_i
      in [a]
          val == 0 ? a : val*10+a
      end
    end

    def parse_input(input)
      input.tr('[]', '').split.map(&:chars).map do |str|
        if str.first == "o" || str.first == "b"
          [str.join]
        elsif str.first == "/" || str.first == "*"
          [str.first, str.last.to_i]
        elsif str[1] == "-"
          ["->",str.first.to_i, str.last.to_i]
        else
          [str.first.to_i]
        end
      end
    end
  end
end
