module ApplicationHelper
  include Pagy::Frontend

  def icon(i18n, extra_classes = "")
    content_tag(:i, "", class: "#{t("icons.#{i18n}")} #{extra_classes}".strip)
  end

  def link_with(title, url, btn_classes)
    content_tag(:a, title.html_safe, href: url, class: "#{btn_classes}")
  end

  def link_to_add_fields(name, f, association, partial_path)
    new_object = f.object.send(association).klass.new
    id = new_object.object_id
    fields = f.fields_for(association, new_object, child_index: id) do |builder|
      # association.to_s.singularize + "_fields"
      render(partial_path, f: builder)
    end
    link_to(name, '#', class: "add_fields btn btn-outline-secondary", data: {id: id, fields: fields.gsub("\n", "")})
  end
end
