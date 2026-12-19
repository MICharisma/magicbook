output_buffer << Reading::Preview.new(@book, @edition, @chapter).render_in(self) do |page|
  page.heading
  page.sections
end
