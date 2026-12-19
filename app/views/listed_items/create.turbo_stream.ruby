list = @listed_item.list
if current_mage && @listed_item.persisted?
  safe_join [
    turbo_stream.replace(dom_id(list, :listed_items_in), listed_items_for(list)),
    turbo_stream.replace(dom_id(list, :new_item_adder_for), listed_item_adder(list))
  ]
elsif @replaced_listed_item && @listed_item.persisted?
  thanks = Phlex::HTML.render_in(self) do |html|
    html.p(class: 'center') { 'Thank you for submitting! This is what your edit looks like. The Mage who created the list will have to accept the submission, and then an admin will approve it.' }
  end
  safe_join [
    turbo_stream.replace(dom_id(@replaced_listed_item), listed_item_display(@listed_item)),
    turbo_stream.prepend(dom_id(@listed_item), thanks)
  ]
else
  thanks = Phlex::HTML.render_in(self) do |html|
    html.p(class: 'center') { 'Thank you for submitting! The Mage who created the list will have to accept the submission, and then an admin will approve it.' }
  end
  safe_join [
    turbo_stream.append(dom_id(list, :listed_items_in), thanks),
    turbo_stream.replace(dom_id(list, :new_item_adder_for), listed_item_adder(list))
  ]
end
