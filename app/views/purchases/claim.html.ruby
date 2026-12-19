output_buffer << Phlex::HTML.render_in(self) do |html|
  html.div(class: 'inviting') do
    if @inviting
      html.p { "A copy of this book is waiting for you.  Ask the person who shared this link to send it to your email address — they can do that from the invitation page in their inbox." }
      html.p { "You'll receive a pdf in your email, and have access to read online." }
      html.p { "The book is updated every week.  You'll have access to all future updates." }
    else
      html.plain "That license has been claimed by four other people. For $10 you can "
      concat link_to 'purchase one', root_url
      html.plain " and invite four people of your own."
    end
    content_for :open_graph do
      concat open_graph_tags_for_purchase @purchase
    end
  end
end
