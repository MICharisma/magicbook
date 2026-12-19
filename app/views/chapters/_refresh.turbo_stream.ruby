book = table_of_content.book
edition = table_of_content.edition
chapter_table_of_content = book.table_of_contents.in_edition(edition).in_chapter(chapter).chapterish.first

turbo_stream.replace dom_id(chapter), partial: 'chapters/edit', locals: {
  chapter: chapter, edition: edition, book: book, chapter_table_of_content: chapter_table_of_content
}
