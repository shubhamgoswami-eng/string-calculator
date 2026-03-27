# frozen_string_literal: true

require_relative '../lib/string_calculator'

RSpec.describe StringCalculator do
  subject(:calc) { described_class.new }

  describe '#add' do
    context 'when given an empty string' do
      it 'returns 0' do
        expect(calc.add('')).to eq(0)
      end
    end

    context 'when given a single number' do
      it 'returns the number itself' do
        expect(calc.add('1')).to eq(1)
      end
    end

    context 'when given two numbers' do
      it 'returns their sum' do
        expect(calc.add('1,5')).to eq(6)
      end
    end

    context 'when given multiple numbers' do
      it 'sums any amount of numbers' do
        expect(calc.add('1,2,3,4,5')).to eq(15)
      end
    end

    context 'when given newlines as separators' do
      it 'treats newline the same as comma' do
        expect(calc.add("1\n2,3")).to eq(6)
      end
    end

    context 'when a custom delimiter is declared' do
      it 'uses the declared delimiter' do
        expect(calc.add("//;\n1;2")).to eq(3)
      end
    end

    context 'when given negative numbers' do
      it 'raises an error naming the negative' do
        expect { calc.add('-1') }
          .to raise_error(ArgumentError, 'negative numbers not allowed -1')
      end

      it 'lists all negatives in the error message' do
        expect { calc.add('2,-4,3,-5') }
          .to raise_error(ArgumentError, 'negative numbers not allowed -4,-5')
      end
    end
  end
end