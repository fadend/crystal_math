require "spec"
require "../src/expr"

describe Expression do
  describe "literals" do
    it "integer" do
      Expression.new("213").eval.should be_close(213.0, 1e-6)
    end

    it "float" do
      Expression.new("3.145").eval.should be_close(3.145, 1e-6)
    end

    it "positive_exponent" do
      Expression.new("1e3").eval.should be_close(1000, 1e-6)
    end

    it "negative_exponent" do
      Expression.new("1e-3").eval.should be_close(1e-3, 1e-6)
    end
  end

  describe "addition" do
    it "1 + 2" do
      Expression.new("1+2").eval.should be_close(3.0, 1e-6)
    end

    it "1 + 2 + 3" do
      Expression.new("1+2+3").eval.should be_close(6.0, 1e-6)
    end
  end

  describe "subtraction" do
    it "1 - 2" do
      Expression.new("1 - 2").eval.should be_close(-1.0, 1e-6)
    end

    it "4 - 3 - 1" do
      Expression.new("4 - 3 - 1").eval.should be_close(0.0, 1e-6)
    end
  end

  describe "multiplication" do
    it "2 * 3" do
      Expression.new("2 * 3").eval.should be_close(6.0, 1e-6)
    end

    it "2 * 3 * 4" do
      Expression.new("2   * 3    *4").eval.should be_close(24.0, 1e-6)
    end
  end

  describe "division" do
    it "12 / 2" do
      Expression.new("12 / 2").eval.should be_close(6.0, 1e-6)
    end

    it "2 * 3 * 4" do
      Expression.new("12 / 0.5").eval.should be_close(24.0, 1e-6)
    end
  end

  describe "exponentiation" do
    it "2 ^ 5" do
      Expression.new("2 ^ 5").eval.should be_close(32.0, 1e-6)
    end

    it "10 ^ 3" do
      Expression.new("10 ^ 3").eval.should be_close(1000, 1e-6)
    end
  end

  describe "mixed" do
    it "3 * 1 + 2 ^ 5" do
      Expression.new("3 * 1 + 2 ^ 5").eval.should be_close(35.0, 1e-6)
    end

    it "1 ^ 5 + 6 * 3 + 24 / 3 * 2" do
      Expression.new("1 ^ 5 + 6 * 3 + 24 / 3 * 2").eval.should be_close(35, 1e-6)
    end
  end

  describe "parens" do
    it "(1 + 2) * 4" do
      Expression.new("(1 + 2) * 4").eval.should be_close(12, 1e-6)
    end

    it "((((1 + 2)))) * 4 ^ (1 + 1)" do
      Expression.new("((((1 + 2)))) * 4 ^ (1 + 1)").eval.should be_close(48, 1e-6)
    end
  end
end
