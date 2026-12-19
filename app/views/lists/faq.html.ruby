output_buffer << ListPage.render_in(self) do |html|
  html.div(id: "list_faq") do
    html.section do
      html.question do
        html.plain "Can I make a list?"
        html.answer { "Any Mage can make a list when they are logged in." }
      end
      html.question do
        html.plain "What is a Mage?"
        html.answer { "A Mage is the single account type used throughout the site." }
      end
      html.question do
        html.plain "What if I received it as a gift?"
        html.answer { "Ask the person who shared the book to send you an invitation. You can also become a Mage by purchasing a copy for your friends and family." }
      end
      html.question do
        html.plain "How can I log in?"
        html.answer { "You received a confirmation link by email. Use it to set your password, then sign in with the same email address." }
      end
      html.question do
        html.plain "Can I add to lists?"
        html.answer { "Many lists allow suggestions even if you are not logged in. Suggested content is visible only after the Mage who created the list approves it." }
      end
      html.question do
        html.plain "How can I format the list?"
        html.answer { "List designations and expressions both allow Markdown formatting.  Markdown is a form of HTML that is more human-readable.  With Markdown, you can do everything that HTML can do, but you don't need to break up your content with tags." }
      end
      html.question do
        html.plain "Can I embed videos and stuff?"
        html.answer { "Yes.  Lists are flexible enough to be fully-featured articles.  There's no limit on length, so you could write an entire article in one list item if you like." }
      end
      html.question do
        html.plain "Why can I add a list to an item in another list?"
        html.answer { "We allow nested lists to support grouped content (for instance, good sideboard spells for each color).  This also supports the randomization tools: maybe your list is ordered but the sub-groups are randomized. Or, other way around, the main list could be randomized but the items in the sub-lists are ordered or even numbered." }
      end
      html.question do
        html.plain "What are the list modes?"
        html.answer { "Randomized lists will appear in a random order every time they are viewed.  Ordered lists will appear in their set order, and Numbered lists will appear in their order with numbers next to each item in the list." }
      end
      html.question do
        html.plain "What does \"just for my invitees\" mean?"
        html.answer { "Lists and list items marked this way are visible only to the four people per purchase that you invited to share your copy of the book." }
      end
    end
  end
end
