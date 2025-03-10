module ApplicationHelper
  include Pagy::Frontend

  def icon(i18n, extra_classes = "")
    content_tag(:i, "", class: "#{t("icons.#{i18n}")} #{extra_classes}".strip)
  end
end
