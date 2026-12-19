output_buffer << Reading::Chapter.new(@book, @edition, @chapter).render_in(self) do |page|
  page.navigation @previous_chapter, @next_chapter
  page.heading
  page.sections
  page.navigation @previous_chapter, @next_chapter
end
