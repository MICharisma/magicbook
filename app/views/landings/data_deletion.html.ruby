output_buffer << Phlex::HTML.render_in(self) do |html|
  html.section(class: "policy") do
    html.section(class: "privacy") do
      html.header { "Ways We Mage - Data Deletion Policy" }
      html.section { "We respect your privacy.  We appreciate any information you choose to share with us, and we intend to use it solely in ways that you approve of." }
      html.section { "If you wish for your personal data and your account to be deleted, we can do so at your request." }
      html.section do
        html.plain "To request data deletion, send an email to our data privacy officer.  "
        concat mail_to 'mike@alphabetix.world'
      end
    end
  end
end
