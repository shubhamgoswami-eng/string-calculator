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
  end
end