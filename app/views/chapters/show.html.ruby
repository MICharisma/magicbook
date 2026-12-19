output_buffer << Reading::FullChapter.new(@book, @edition, @chapter).render_in(self) do |page|
  page.navigation @previous_chapter, @next_chapter
  page.heading
  page.tags
  page.sections
  page.navigation @previous_chapter, @next_chapter
end
