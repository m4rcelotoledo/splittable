# frozen_string_literal: true

class Splittable::Normalize
  include Splittable::InputValidator

  def initialize(value:, installments:, precision: 2)
    validate_precision!(precision)
    validate_installments!(installments)

    @value = coerce_decimal(value, 'value').truncate(precision)
    @installments = installments.map { |installment| coerce_decimal(installment, 'installment').round(precision) }
  end

  def call
    decimal_difference = value - installments.sum
    installments[0] += decimal_difference

    installments
  end

  private

  attr_reader :value
  attr_accessor :installments

  def validate_installments!(installments)
    return if installments.is_a?(Array) && !installments.empty?

    raise ArgumentError, 'installments should be a non-empty array'
  end
end
