output_buffer << Phlex::HTML.render_in(self) do |html|
  html.main(class: "tagging-admin") do
    html.header do
      html.p(class: "tagging-admin-kicker") { "Mage club" }
      html.h1 { "Tagging" }
      html.p { "Create styles and tags here, then apply a tag to a list. System rows are kept visible but protected. Each style has a color; mages can override those colors on their profile." }
    end
    html.section(class: "tag-context-create") do
      html.h2 { "Add a tag style" }
      concat(form_with model: [:admin, @tag_context] do |form|
        concat render "form", form: form
        concat form.submit "Add style"
      end)
    end
    @tag_contexts.each do |tag_context|
      html.section(class: "tag-context", id: dom_id(tag_context)) do
        html.header do
          html.h2 do
            html.span(class: "tag-style-swatch", style: "--tag-color: #{tag_context.color}")
            concat tag_context.name
          end
          html.p do
            html.code { tag_context.slug }
            html.plain " · "
            concat tag_context.kind
            html.plain " · "
            html.code { tag_context.color }
          end
          html.p do
            concat link_to "Edit style", edit_admin_tag_context_path(tag_context)
            unless tag_context.system?
              concat button_to "Delete style", admin_tag_context_path(tag_context), method: :delete, data: { turbo_confirm: "Delete this tag style?" }
            end
          end
        end
        html.div(class: "tag-context-add-tag") do
          html.h3 { "Add a tag" }
          concat(form_with model: [:admin, tag_context, tag_context.tags.new] do |form|
            concat render "admin/tags/form", form: form
            concat form.submit "Add tag"
          end)
        end
        html.ul(class: "tag-list") do
          tag_context.tags.order(:name).each do |tag|
            html.li(id: dom_id(tag)) do
              html.div do
                html.strong { tag.name }
                html.code { tag.slug }
                if tag.system?
                  html.span(class: "tag-system") { "system" }
                end
              end
              unless tag.system?
                html.p do
                  concat link_to "Edit tag", edit_admin_tag_context_tag_path(tag_context, tag)
                  concat button_to "Delete tag", admin_tag_context_tag_path(tag_context, tag), method: :delete, data: { turbo_confirm: "Delete this tag?" }
                end
              end
              concat(form_with url: admin_taggings_path, scope: :tagging, class: "tag-list-application" do |form|
                concat form.hidden_field :tag_id, value: tag.id
                concat form.label :list_id, "Apply to list"
                concat form.collection_select :list_id, @lists, :id, :name, { prompt: "Choose a list" }
                concat form.submit "Apply"
              end)
              list_taggings = tag.taggings.select { |tagging| tagging.taggable_type == "List" }
              if list_taggings.any?
                html.p(class: "tagged-lists") do
                  html.plain "On: "
                  list_taggings.each do |tagging|
                    concat link_to tagging.taggable.name, tagging.taggable
                    concat button_to "Remove", admin_tagging_path(tagging), method: :delete, data: { turbo_confirm: "Remove this tag from the list?" }
                  end
                end
              end
            end
          end
        end
      end
    end
  end
end
