output_buffer << Phlex::HTML.render_in(self) do
  state = { revision: MixingBoard::ActorIdentity.revision_of(record), status: MixingBoard::ActorIdentity.status_of(record) }
  concat link_to 'approve', polymorphic_path([:approve, record], **state), data: { turbo_method: :put, turbo_stream: true }
  concat(form_with url: polymorphic_path([:reject, record], **state), method: :put, data: { turbo_stream: true } do |form|
    concat form.text_field :reason, required: true, maxlength: 2000, placeholder: "Reason for rejection", aria: { label: "Reason for rejection" }
    concat form.submit 'reject'
  end)
end
