module FormatHelper
  def format_date(datetime)
    datetime&.strftime('%B %d, %Y')
  end
end
