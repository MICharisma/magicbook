output_buffer << Phlex::HTML.render_in(self) do |html|
  html.main(class: "auth-page#{' auth-page-has-aside' if local_assigns[:aside].present?}") do
    html.section(class: "auth-panel") do
      if local_assigns[:kicker].present?
        html.p(class: "auth-kicker") { kicker }
      end
      html.h1 { title }
      if local_assigns[:lede].present?
        html.p(class: "auth-lede") { lede }
      end
      if notice.present?
        html.p(class: "auth-flash is-notice", role: "status") { notice }
      end
      if alert.present?
        html.p(class: "auth-flash is-alert", role: "alert") { alert }
      end
      concat yield
    end
    concat local_assigns[:aside]
  end
end
