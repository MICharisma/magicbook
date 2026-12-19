output_buffer << Phlex::HTML.render_in(self) do
  concat(form_with model: @card_inclusion, local: true, data: { turbo_stream: true } do |card_inclusion_form|
    concat card_inclusion_form.text_field :card_name
    concat card_inclusion_form.submit :include
    concat card_inclusion_form.hidden_field :piece_id, :value => @piece.id
    concat card_inclusion_form.hidden_field :piece_type, :value => @piece.class.name
  end)
end
