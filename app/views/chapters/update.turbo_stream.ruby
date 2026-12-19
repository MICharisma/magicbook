turbo_stream.replace dom_id(@edition, :chapters), partial: 'chapters/list', locals: {
  book: @chapter_table_of_content.book, edition: @edition, edition_table_of_content: @chapter_table_of_content.parent
}
