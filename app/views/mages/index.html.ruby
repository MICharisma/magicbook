output_buffer << Phlex::HTML.render_in(self) do |html|
  @mages.each do |mage|
    concat(div_for mage do
      concat mage.email
      if mage.admin?
        html.plain " (admin)"
      end
    end)
  end
  concat(form_with url: ramp_mages_path do |form|
    concat form.email_field :email
    concat form.submit 'Send access invitation'
  end)
end
