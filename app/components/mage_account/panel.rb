# frozen_string_literal: true

class MageAccount::Panel < Phlex::HTML
  include Phlex::Rails::Helpers::Routes
  include Phlex::Rails::Helpers::LinkTo
  include Phlex::Rails::Helpers::FormFor
  include Phlex::Rails::Helpers::FormWith
  register_output_helper :wwemc_purchase
  register_value_helper :notice
  register_value_helper :alert

  def initialize(title, lede, book_offer: false)
    @book_offer = book_offer
    @title = title
    @lede = lede
  end

  def view_template
    main(id: "main-content", tabindex: -1, class: ["auth-page", ("auth-page-has-aside" if @book_offer)]) do
      section(class: "auth-panel") do
        p(class: "auth-kicker") { "Mage account" }
        h1 { @title }
        p(class: "auth-lede") { @lede }
        p(class: "auth-flash is-notice", role: "status") { notice } if notice.present?
        p(class: "auth-flash is-alert", role: "alert") { alert } if alert.present?
        yield
      end
      book_offer if @book_offer
    end
  end

  def account_form(resource, as:, url:, **options)
    div(class: "auth-form") do
      form_for resource, as: as, url: url, **options do |form|
        render partial("devise/shared/error_messages", resource: resource)
        yield form
      end
    end
  end

  def email(form, required: true, **options)
    div(class: "field") do
      form.label :email
      form.email_field :email, autofocus: true, autocomplete: "email", required: required, **options
    end
  end

  def submit(form, text)
    div(class: "actions") { form.submit text, class: "auth-button auth-button-primary" }
  end

  def account_links
    render partial("devise/shared/links")
  end

  def email_link
    div(class: "auth-form") do
      form_with url: magic_link_path, method: :post, data: { turbo: false } do |form|
        email form
        submit form, "Email sign-in link"
      end
    end
  end

  private

  def book_offer
    aside(class: "auth-purchase") do
      div(class: "auth-purchase-copy") do
        p(class: "auth-kicker") { "New here" }
        h2 { "Buy the book" }
        p { "A purchase creates your mage account and unlocks the online edition." }
      end
      wwemc_purchase 'Buy the book'
    end
  end
end
