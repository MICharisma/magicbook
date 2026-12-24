output_buffer << Phlex::HTML.render_in(self) do |html|
  html.doctype
  html.html(lang: "en") do
    html.head do
      html.title do
        html.plain "Ways We Mage"
        concat @html_title ? " - #{@html_title}" : ''
      end
      html.meta(name: "viewport", content: "width=device-width, initial-scale=1")
      concat csrf_meta_tags
      html.meta(name: "app-analytics", content: analytics_context.to_json)
      concat stylesheet_link_tag 'application', media: 'all', 'data-turbo-track': 'reload'
      concat google_analytics
      concat google_fonts
      concat beleren_font_stylesheet
      concat yield :head
      concat yield :open_graph
      concat vite_client_tag
      concat vite_javascript_tag 'application'
      if ENV["UMAMI_SCRIPT_URL"].present? && ENV["UMAMI_WEBSITE_ID"].present?
        html.script(defer: "defer", src: ENV["UMAMI_SCRIPT_URL"], data: {
          website_id: ENV["UMAMI_WEBSITE_ID"], domains: ENV["UMAMI_DOMAINS"],
          exclude_search: "true", exclude_hash: "true"
        })
      end
    end
    html.body(class: ('library-home' if current_page?(root_path)).to_s) do
      html.a(href: "#main-content", class: "skip-link") { "Skip to main content" }
      concat render 'layouts/masthead'
      concat review_kit
      page_body = capture { yield }
      if page_body.include?("<main")
        concat page_body
      else
        html.main(id: "main-content", tabindex: -1, class: "mage-main") { concat page_body }
      end
      html.footer(class: "mage-footer") do
        unless current_page?(root_path)
          concat link_to "Ways We Enjoy Magic Cards · #{Book.featured.formatted_price}", wwemc_path, id: "site_subtitle"
        end
        concat footer_links
        concat ways_we_mage_social_links
      end
    end
  end
end
