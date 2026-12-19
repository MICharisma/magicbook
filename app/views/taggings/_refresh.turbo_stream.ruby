tags = applied_tags_for(@taggable)
tags = safe_join([tags, tag.p(@tag_notice, role: 'status')]) if @tag_notice

updates = [
  turbo_stream.replace(dom_id(@taggable, :applied_tags), tags),
  turbo_stream.replace(dom_id(@taggable, :apply_tag), apply_existing_tag_to(@taggable))
]
if @tag&.errors&.any?
  updates << turbo_stream.replace(dom_id(@taggable, :create_tag), create_tag_for(@taggable))
end
safe_join updates
