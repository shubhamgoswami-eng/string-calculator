# frozen_string_literal: true

class StringCalculator
  def add(numbers)
    return 0 if numbers.empty?

    delimiter, body = extract_delimiter_and_body(numbers)
    values = tokenize(body, delimiter)

    assert_no_negatives!(values)

    values.sum
  end

  private

  def tokenize(body, delimiter)
    body
      .gsub("\n", ',')
      .split(/#{delimiter}/)
      .map(&:to_i)
  end

  def extract_delimiter_and_body(input)
    if input.start_with?('//')
      header, body = input.split("\n", 2)
      [Regexp.escape(header[2..-1]), body]
    else
      [',', input]
    end
  end

  def assert_no_negatives!(values)
    negatives = values.select { |n| n < 0 }
    return if negatives.empty?

    raise ArgumentError, "negative numbers not allowed #{negatives.join(',')}"
  end
end