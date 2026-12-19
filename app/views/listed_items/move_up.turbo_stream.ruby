if @previous_item
  list = @listed_item.list
  turbo_stream.replace dom_id(list, :listed_items_in), listed_items_for(list, list.ordered_items)
end
