output_buffer << Phlex::HTML.render_in(self) do |html|
  html.div(id: "list_navigation", class: "header_links") do
    concat link_to 'Newest', :sort => 'recent'
    concat link_to 'Alpha', :sort => 'alpha'
    concat begin_list_link
  end
  html.div(id: "lists") do
    if params[:page].blank?
      html.em do
        html.plain "examples of list formatting"
        html.span { " <- get to know the tools" }
      end
      html.section do
        @examplary.each do |list|
          concat(div_for list, :class => cycle(:three, :five, :seven, :five) do
            concat link_to list.name, list
            concat publish_controls_for list
            concat pin_controls_for list
          end)
        end
      end
    end
    html.em do
      html.plain "pinned lists"
      html.span { " <- be sure to take a look" }
    end
    html.section do
      @prominent.each do |list|
        concat(div_for list, :class => cycle(:one, :nine) do
          concat link_to list.name, list
          concat publish_controls_for list
          concat pin_controls_for list
        end)
      end
    end
    html.em do
      concat params[:sort] || 'shuffled'
      html.span { " <- the bulk of lists are found here" }
    end
    html.section(class: "shown") do
      @lists.each do |list|
        concat(div_for list, :class => cycle(:one, :two, :three, :four, :five, :six, :seven, :eight, :nine) do
          concat link_to list.name, list
          concat publish_controls_for list
          concat pin_controls_for list
        end)
      end
      concat paginate @lists
    end
    html.em do
      html.plain "seeking suggestions"
      html.span { " <- share your knowledge of community and culture!" }
    end
    html.section do
      @suggestion_seeking.each do |list|
        concat(div_for list, :class => cycle(:two, :four, :six, :eight) do
          concat link_to list.name, list
          concat publish_controls_for list
          concat pin_controls_for list
        end)
      end
    end
    if @lists.last_page?
      html.em do
        html.plain "out of the way"
        html.span { " <- these aren't as public-facing but still receive suggestions sometimes" }
      end
      html.section do
        @deferred.each do |list|
          concat(div_for list, :class => cycle(:one, :two, :three, :four, :five, :six, :seven, :eight, :nine) do
            concat link_to list.name, list
            concat publish_controls_for list
            concat pin_controls_for list
          end)
        end
      end
    end
  end
end
