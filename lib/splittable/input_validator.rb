# frozen_string_literal: true

module Splittable::InputValidator
  private

  def coerce_decimal(raw_value, field_name)
    raise ArgumentError, "#{field_name} must be numeric" if raw_value.nil?

    decimal = BigDecimal(raw_value, 15)
    raise ArgumentError, "#{field_name} must be numeric" unless decimal.finite?

    decimal
  rescue ArgumentError, TypeError
    raise ArgumentError, "#{field_name} must be numeric"
  end

  def validate_precision!(precision)
    return if precision.is_a?(Integer) && !precision.negative?

    raise ArgumentError, 'precision should be a non-negative integer'
  end
end
