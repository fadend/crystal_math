require "./expr"

def main
  if ARGV.size == 1
    e = Expression.new(ARGV[0])
    puts e.eval
  end
end

main
