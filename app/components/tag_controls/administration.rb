# frozen_string_literal: true

class TagControls::Administration < Phlex::HTML
  include Phlex::Rails::Helpers::Routes
  include Phlex::Rails::Helpers::LinkTo

  def view_template
    main(id: "main-content", tabindex: -1, class: "tagging-admin") { yield }
  end

  def introduction
    if StageDirection::Staging.enabled?
      nav(aria: { label: "Staging reports" }) do
        a(href: "/admin/reports/coverage") { "Coverage" }
        plain " · "
        a(href: "/admin/reports/behaviors") { "Behavior inventory" }
      end
    end
    header do
      p(class: "tagging-admin-kicker") { "Mage club" }
      h1 { "Tagging" }
      p { "Create styles and tags here, then apply a tag to a list. System rows are kept visible but protected. Each style has a color; mages can override those colors on their profile." }
    end
  end

  def add_style(context)
    section(class: "tag-context-create") do
      h2 { "Add a tag style" }
      style_form context, submit: "Add style"
    end
  end

  def style_form(context, submit:)
    render TagControls::AdminForm.new(context, submit:)
  end

  def tag_form(context, tag, submit:)
    render TagControls::AdminForm.new(context, tag:, submit:)
  end

  def styles(contexts, lists:)
    contexts.each { |context| render TagControls::StyleSection.new(context:, lists:) }
  end

  def back_to_tagging
    p { link_to "Back to tagging", admin_tag_contexts_path }
  end
end
