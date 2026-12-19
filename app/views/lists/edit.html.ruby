output_buffer << ListPage.render_in(self) do |html|
  html.div(class: "list") do
    concat(form_with model: @list, local: true do |list_form|
      if @list.errors[:name].present?
        html.p(class: "center") { @list.errors.full_messages_for(:name).to_sentence }
      end
      concat(div_for @list, :name_of do
        concat list_form.text_field :name, :placeholder => 'Name the list'
      end)
      concat(div_for @list, :description_of do
        concat list_form.text_area :description, :placeholder => 'Describe the list (optional)'
      end)
      concat(div_for @list, :privacy_options_for do
        html.privacy do
          concat list_form.radio_button :privacy, :draft
          concat list_form.label :privacy, :draft
        end
        html.privacy do
          concat list_form.radio_button :privacy, :unreviewed
          concat list_form.label :privacy_unreviewed, 'Public'
        end
        html.privacy do
          concat list_form.radio_button :privacy, :unreviewed_secret
          concat list_form.label :privacy_unreviewed_secret, 'Just for my invitees'
        end
      end)
      concat(div_for @list, :sorting_options_for do
        html.order do
          concat list_form.radio_button :mode, :numbered
          concat list_form.label :mode, :numbered
        end
        html.order do
          concat list_form.radio_button :mode, :ordered
          concat list_form.label :mode, :ordered
        end
        html.order do
          concat list_form.radio_button :mode, :randomized
          concat list_form.label :mode, :randomized
        end
      end)
      concat(div_for @list, :suggestion_options_for do
        html.policy do
          concat list_form.radio_button :suggestability, :defer
          concat list_form.label :suggestability_defer, 'No suggestions please'
        end
        html.policy do
          concat list_form.radio_button :suggestability, :languish
          concat list_form.label :suggestability_languish, 'Allow suggestions but do not notify me'
        end
        html.policy do
          concat list_form.radio_button :suggestability, :notify
          concat list_form.label :suggestability_notify, 'Notify me'
        end
      end)
      concat(div_for @list, :submission_of do
        concat list_form.submit
      end)
    end)
  end
end
