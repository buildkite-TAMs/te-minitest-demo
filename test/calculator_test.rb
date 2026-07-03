require_relative "test_helper"

class CalculatorTest < Minitest::Test
  def setup
    @calc = Calculator.new
  end

  def test_adds_two_positive_numbers
    assert_equal 5, @calc.add(2, 3)
  end

  def test_adds_a_negative_and_a_positive_number
    assert_equal 6, @calc.add(-4, 10)
  end

  def test_subtracts_the_second_number_from_the_first
    assert_equal 6, @calc.subtract(10, 4)
  end

  def test_multiplies_two_numbers
    assert_equal 42, @calc.multiply(6, 7)
  end

  def test_divides_two_numbers_and_returns_a_float
    assert_equal 4.5, @calc.divide(9, 2)
  end

  def test_raises_argument_error_when_dividing_by_zero
    error = assert_raises(ArgumentError) { @calc.divide(1, 0) }
    assert_match(/divide by zero/, error.message)
  end
end
