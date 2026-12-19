safe_join [
  turbo_stream.append(dom_id(@table_of_content, :paragraphs), paragraph_control(@paragraph_table_of_content)),
  turbo_stream.replace(dom_id(@table_of_content, :append_paragraph_form), paragraph_append_control(@table_of_content))
]
