# frozen_string_literal: true

class Splittable::Division
  include Splittable::InputValidator

  def initialize(value:, quantity:, precision: 2)
    validate_precision!(precision)
    validate_quantity!(quantity)

    @precision = precision
    @value = coerce_decimal(value, 'value').truncate(precision)
    @quantity = quantity
  end

  def call
    partial_value = (value / quantity).truncate(precision)
    installments = [partial_value] * quantity
    installments[0] += value - installments.sum.to_d

    installments
  end

  private

  attr_reader :value, :quantity, :precision

  def validate_quantity!(quantity)
    raise ArgumentError, 'quantity should be positive' if quantity.nil?
    raise ArgumentError, 'quantity should be an integer' unless quantity.is_a?(Integer)
    return if quantity.positive?

    raise ArgumentError, 'quantity should be positive'
  end
end
