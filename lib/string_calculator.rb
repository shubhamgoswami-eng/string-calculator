# frozen_string_literal: true

class StringCalculator
  def add(numbers)
    return 0 if numbers.empty?

    delimiter, body = extract_delimiter_and_body(numbers)
    body.gsub("\n", ',').split(/#{delimiter}/).map(&:to_i).sum
  end

  private

  def extract_delimiter_and_body(input)
    if input.start_with?('//')
      header, body = input.split("\n", 2)
      [Regexp.escape(header[2..-1]), body]
    else
      [',', input]
    end
  end
end