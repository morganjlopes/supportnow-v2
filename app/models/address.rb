class Address < ApplicationRecord
  geocoded_by :address

  after_validation :geocode

  def address
    [street_line_1, street_line_2, city, state].compact.join(', ')
  end

  def address_changed?
    street_line_1_changed? || city_changed? || state_changed?
  end
end
