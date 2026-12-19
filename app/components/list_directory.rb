# frozen_string_literal: true

class ListDirectory < ListPage
  include Phlex::Rails::Helpers::Routes
  include Phlex::Rails::Helpers::LinkTo
  register_output_helper :paginate
  register_value_helper :cycle

  COLORS = %i[one two three four five six seven eight nine].freeze
  PINS = { "e" => :examplary, "p" => :prominent, "s" => :suggestion_seeking, "d" => :deferred }.freeze

  def initialize(viewer)
    @viewer = viewer
  end

  def view_template
    div(id: "list_navigation", class: "header_links") do
      link_to "Newest", lists_path(sort: "recent")
      link_to "Alpha", lists_path(sort: "alpha")
      link_to "Begin new list", @viewer ? new_list_path : new_mage_session_path, id: "new_list_link"
    end
    div(id: "lists") { yield }
  end

  def examples(lists)
    heading "examples of list formatting", "get to know the tools"
    section { entries(lists, colors: %i[three five seven five]) }
  end

  def pinned(lists)
    heading "pinned lists", "be sure to take a look"
    section { entries(lists, colors: %i[one nine]) }
  end

  def results(lists, sort:)
    heading sort || "shuffled", "the bulk of lists are found here"
    section(class: "shown") do
      entries(lists)
      paginate lists
    end
  end

  def seeking_suggestions(lists)
    heading "seeking suggestions", "share your knowledge of community and culture!"
    section { entries(lists, colors: %i[two four six eight]) }
  end

  def deferred(lists)
    heading "out of the way", "these aren't as public-facing but still receive suggestions sometimes"
    section { entries(lists) }
  end

  private

  def heading(title, hint)
    em do
      plain title
      span { " <- #{hint}" }
    end
  end

  def entries(lists, colors: COLORS)
    lists.each do |list|
      div(id: dom_id(list), class: [dom_class(list), cycle(*colors)]) do
        link_to list.name, list
        publish_controls list if list.draft? && list.mage == @viewer
        pin_controls list if @viewer&.admin?
      end
    end
  end

  def publish_controls(list)
    div(class: "right") do
      link_to "publish", list_path(list, list: { privacy: "unreviewed" }), method: :put
      link_to "[for my invitees]", list_path(list, list: { privacy: "unreviewed_secret" }), method: :put
    end
  end

  def pin_controls(list)
    div(class: "right") do
      PINS.each do |label, pin|
        link_to label, list_path(list, list: { pin: pin }), data: { turbo_method: :put, turbo_stream: true }
      end
    end
  end
end
