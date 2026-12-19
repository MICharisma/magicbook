turbo_stream.replace dom_id(@chapter), partial: 'chapters/edit', locals: {
  chapter: @chapter, edition: @table_of_content.edition, book: @table_of_content.book,
  chapter_table_of_content: @table_of_content.parent
}
