module ApplicationHelper
  include Pagy::Frontend

  def icon(i18n, extra_classes = "")
    content_tag(:i, "", class: "#{t("icons.#{i18n}")} #{extra_classes}".strip)
  end

  def link_with(title, url, btn_classes)
    content_tag(:a, title.html_safe, href: url, class: "#{btn_classes}")
  end
end
