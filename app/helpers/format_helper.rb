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

  def humanize_date(date)
    if date.to_date == Date.today
      'Today'
    elsif date.to_date == Date.tomorrow
      'Tomorrow'
    elsif date.to_date == Date.yesterday
      'Yesterday'
    elsif date > 1.minute.from_now
      format_date(date)
    else
      'Just now'
    end
  end

  def cents_to_currency(cents, precision = 0)
    format_currency(cents.to_f / 100, precision)
  end
end
