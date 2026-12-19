if current_mage
  <<~JS
    $('##{j dom_id(@listed_item.list, :listed_items_in)}').append('#{j listed_item_display(@listed_item)}');
    $('#form_for_listed_item')[0].reset();
    $(document).trigger('autocard');
  JS
elsif @listed_item.replacing.present?
  <<~JS
    $('#form_for_listed_item').replaceWith('#{j listed_item_display(@listed_item)}');
    $('##{j dom_id(@listed_item)}').prepend('<p class="center">Thank you for submitting!  This is what your edit looks like. The Mage who created the list will have to accept the submission, and then an admin will approve it.</p>')
  JS
else
  <<~JS
    $('##{j dom_id(@listed_item.list, :listed_items_in)}').append('<p class="center">Thank you for submitting! The Mage who created the list will have to accept the submission, and then an admin will approve it.</p>');
    $('#form_for_listed_item')[0].reset();
  JS
end
