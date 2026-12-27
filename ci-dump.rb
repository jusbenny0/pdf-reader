require "pdf/reader"
def try; yield; rescue StandardError, SystemStackError => e; "#{e.class}: #{e.message}"; end
Dir.glob("spec/data/**/*.pdf").sort.each do |f|
  pages = try { PDF::Reader.new(f).pages }
  next puts("#{f} OPEN #{pages}") if pages.is_a?(String)
  pages.each do |p|
    puts "#{f} p#{p.number} text #{try { p.text }.inspect}"
    puts "#{f} p#{p.number} boxes #{try { p.boxes.inspect }}"
    puts "#{f} p#{p.number} origin #{try { [p.origin.x, p.origin.y].inspect }}"
    puts "#{f} p#{p.number} size #{try { [p.width, p.height].inspect }}"
    puts "#{f} p#{p.number} annots #{try { p.annotations.map { |a| a.rect.to_a }.inspect }}"
  end
end
