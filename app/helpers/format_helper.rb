module FormatHelper
  def format_date(datetime)
    datetime&.strftime('%B %d, %Y')
  end

  def format_percentage(number, precision = 0)
    number_to_percentage(number, precision: precision)
  end

  def format_currency(number, precision = 0)
    number_to_currency(number, precision: precision)
  end
end
