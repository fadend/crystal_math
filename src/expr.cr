require "string_scanner"

class Expression
  @ops = [] of String
  @vals = [] of Float64

  def initialize(@expr : String)
  end

  def self.priority(op : String) : Int32
    case op
    when "+", "-"
      return 1
    when "*", "/"
      return 2
    when "^"
      return 3
    else
      return -1
    end
  end

  def apply_op(op : String)
    right = @vals.pop
    left = @vals.pop
    case op
    when "+"
      @vals.push(left + right)
    when "-"
      @vals.push(left - right)
    when "*"
      @vals.push(left * right)
    when "/"
      @vals.push(left / right)
    when "^"
      @vals.push(left ** right)
    else
      raise "Unknown op: #{op}"
    end
  end

  def eval : Number
    scanner = StringScanner.new(@expr)
    until scanner.eos?
      scanner.skip(/\s+/)
      op = scanner.scan(/[-+*\/^()]/)
      if op == "("
        @ops.push("(")
      elsif op == ")"
        while @ops[-1] != "("
          apply_op(@ops.pop)
        end
        @ops.pop
      elsif !op.nil?
        op_priority = self.class.priority(op)
        while !@ops.empty? && self.class.priority(@ops[-1]) >= op_priority
          apply_op(@ops.pop)
        end
        @ops.push(op)
      else
        scanner.skip(/\s+/)
        num_str = scanner.scan(/[0-9]+(\.[0-9]+)?(e-?[0-9]+)?/)
        if !num_str.nil?
          @vals.push(num_str.to_f)
        else
          raise "Unknown pattern: #{scanner.rest}"
        end
      end
    end
    until @ops.empty?
      apply_op(@ops.pop)
    end
    return @vals[-1]
  end
end
