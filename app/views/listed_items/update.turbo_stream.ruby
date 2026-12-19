if @listed_item.removed? || @was_suggested
  list = @listed_item.list
  turbo_stream.replace dom_id(list, :listed_items_in), listed_items_for(list, list.ordered_items)
else
  turbo_stream.replace dom_id(@listed_item), listed_item_display(@listed_item)
end
