require 'csv'
require 'pp'
require 'set'

module Day5
  class Part2
    def run(input_file)
      input = File.read(input_file)
      buttons = parse_input(input)
      
      seen = Set.new([0])
      c = 1
      
      loop do
        apply_buttons(buttons,seen)
          break if seen.length == c
          c = seen.length
        end

      seen.sum
    end

    def apply_buttons(buttons, seen)
      new_vals = Set.new
      seen.each do |val|
        buttons.each do |button|
          new_vals << apply_button(button,val)
        end
      end

      seen.merge(new_vals)
    end

    def apply_button(button, val)
      new_val = 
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

        new_val <= 9999 ? new_val : val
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
