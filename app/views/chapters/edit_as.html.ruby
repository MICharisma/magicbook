output_buffer << Phlex::HTML.render_in(self) do
  concat(div_with_data_for @book, :class => 'editing' do
    if edition = @edition
      concat(div_with_data_for edition do
        chapter = @chapter
        concat link_to 'Previous Chapter', edit_as_chapter_path(@previous_chapter, :book_id => @book.id), :class => 'previous_chapter' if @previous_chapter
        concat link_to 'Next Chapter', edit_as_chapter_path(@next_chapter, :book_id => @book.id), :class => 'next_chapter' if @next_chapter
        concat link_to 'promote', promote_chapter_path(chapter, book_id: @book.id, edition_id: edition.id), class: 'right', title: "put before previous chapter (at #{@table_of_content.ordering})", data: { turbo_method: :put } if TableOfContent.chapterish.where(edition: edition, ordering: @table_of_content.ordering - 1).present?
        concat render :partial => 'edit', :locals => {:chapter => @chapter, :edition => @edition, :book => @book, :chapter_table_of_content => @table_of_content}
      end)
    end
  end)
end
