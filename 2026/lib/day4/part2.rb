require 'csv'
require 'pp'

module Day4
  class Part2
    def run(input_file)
      barcodes = File.read(input_file).split.map(&:chars)
      
      long_barcode = barcodes.inject(&:+)

      instructions(long_barcode)
    end

    def instructions(barcode)
      barcode = barcode.map { |c| c == "?" ? nil : c }

      (1..barcode.length).each do |n|
        sections = barcode.each_slice(n).to_a
        rpad(sections.last,n)
        return n if sections.transpose.all? { _1.compact.uniq.length <= 1 }
      end
    end

    def rpad(a,s)
      while(a.length < s)
        a << nil
      end
    end
  end
end
