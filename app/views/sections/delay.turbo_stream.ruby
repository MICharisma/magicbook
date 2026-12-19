updates = [@previous_chapter, @chapter].uniq.map do |chapter|
  render 'chapters/refresh', chapter: chapter, table_of_content: @table_of_content
end
safe_join updates
