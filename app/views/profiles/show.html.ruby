output_buffer << MageAccount::Panel.new(
  "Profile", "Choose your own colors for tag styles. Site defaults apply until you change them."
).render_in(self) do |page|
  page.render TagControls::ProfileColors.new(contexts: @tag_contexts)
  page.nav(class: "auth-links") { page.link_to "Account settings", edit_mage_registration_path }
end
