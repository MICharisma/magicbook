# frozen_string_literal: true

class TagControls::StylePicker < TagControls::Panel
  register_value_helper :resolved_tag_style_color

  def initialize(taggable:, contexts:, selected_id:)
    @taggable = taggable
    @contexts = contexts
    @selected_id = selected_id
    @selected = contexts.detect { |context| context.id == selected_id }
  end

  def view_template
    div(class: "tagging-style-picker#{" is-styled" if @selected}", data: { create_tag_target: "picker" },
      style: tag_style_css(@selected).to_s) do
      menu_id = dom_id(@taggable, :tag_style_menu)
      trigger(menu_id)
      styles(menu_id)
    end
    input(type: "hidden", name: "tag_context_id", value: @selected_id.to_s, data: { create_tag_target: "style" })
  end

  private

  def trigger(menu_id)
    title = @selected ? "Style: #{@selected.name}" : "Choose a style"
    button(type: "button", class: "tagging-icon-button tagging-style-trigger", title: title,
      data: { create_tag_target: "trigger", action: "click->create-tag#toggleMenu" },
      aria: { haspopup: "listbox", expanded: "false", controls: menu_id, label: title }) do
      @selected ? @selected.name : "#"
    end
  end

  def styles(menu_id)
    div(class: "tagging-style-menu", id: menu_id, data: { create_tag_target: "menu" },
      role: "listbox", aria: { label: "Style" }, hidden: true) do
      style_option(nil)
      @contexts.each { |context| style_option(context) }
    end
  end

  def style_option(context)
    selected = context == @selected
    button(type: "button", role: "option", aria: { selected: selected.to_s },
      class: ("is-selected" if selected).to_s, style: (tag_style_css(context).to_s if context),
      data: {
        action: "click->create-tag#chooseStyle",
        style_id: context&.id.to_s,
        style_name: context&.name.to_s,
        style_color: (resolved_tag_style_color(context).to_s if context)
      }) { context ? context.name : "No style" }
  end
end
