output_buffer << ListPage.render_in(self) do |page|
  page.div(id: "list_faq") do
    page.section do
      page.faq "Can I make a list?",
        "Any Mage can make a list when they are logged in."
      page.faq "What is a Mage?",
        "A Mage is the single account type used throughout the site."
      page.faq "What if I received it as a gift?",
        "Ask the person who shared the book to send you an invitation. You can also become a Mage by purchasing a copy for your friends and family."
      page.faq "How can I log in?",
        "You received a confirmation link by email. Use it to set your password, then sign in with the same email address."
      page.faq "Can I add to lists?",
        "Many lists allow suggestions even if you are not logged in. Suggested content is visible only after the Mage who created the list approves it."
      page.faq "How can I format the list?",
        "List designations and expressions both allow Markdown formatting.  Markdown is a form of HTML that is more human-readable.  With Markdown, you can do everything that HTML can do, but you don't need to break up your content with tags."
      page.faq "Can I embed videos and stuff?",
        "Yes.  Lists are flexible enough to be fully-featured articles.  There's no limit on length, so you could write an entire article in one list item if you like."
      page.faq "Why can I add a list to an item in another list?",
        "We allow nested lists to support grouped content (for instance, good sideboard spells for each color).  This also supports the randomization tools: maybe your list is ordered but the sub-groups are randomized. Or, other way around, the main list could be randomized but the items in the sub-lists are ordered or even numbered."
      page.faq "What are the list modes?",
        "Randomized lists will appear in a random order every time they are viewed.  Ordered lists will appear in their set order, and Numbered lists will appear in their order with numbers next to each item in the list."
      page.faq "What does \"just for my invitees\" mean?",
        "Lists and list items marked this way are visible only to the four people per purchase that you invited to share your copy of the book."
    end
  end
end
