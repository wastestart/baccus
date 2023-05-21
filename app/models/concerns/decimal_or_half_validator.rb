class DecimalOrHalfValidator < ActiveModel::EachValidator
  def validate_each(record, attribute, value)
    return if value.nil?
    return if (value % 0.5).zero?

    record.errors.add(attribute, 'must be a whole number or a decimal of 0.5')
  end
end