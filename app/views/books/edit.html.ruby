output_buffer << Phlex::HTML.render_in(self) do |html|
  concat(div_with_data_for @book, :class => 'editing' do
    html.header { @book.title }
    if edition = @edition
      concat(div_with_data_for edition do
        html.header do
          html.plain "version "
          concat edition.version
        end
        concat link_to 'freeze', freeze_edition_path(edition, :book_id => @book), :method => :put
        if edition.release.blank?
          concat link_to 'release!', release_edition_path(edition, :book_id => @book), :method => :put
        end
        concat render 'chapters/list', book: @book, edition: edition, edition_table_of_content: @edition_table_of_content
      end)
    else
      concat link_to 'Begin first edition', new_edition_path(:book_id => @book.id)
    end
  end)
  concat render 'form', :book => @book
end
