module FormatHelper
  def format_date(datetime)
    datetime&.strftime('%B %m, %Y')
  end
end
