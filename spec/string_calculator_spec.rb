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
  end
end