safe_join [
  turbo_stream.append(dom_id(@table_of_content.paragraph, :citations), citation_control(@citation_table_of_content)),
  turbo_stream.replace(dom_id(@table_of_content, :append_citation_form), citation_append_control(@table_of_content))
]
