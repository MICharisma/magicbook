output_buffer << Phlex::HTML.render_in(self) do |html|
  concat(form_for(Purchase.new) do |f|
    html.script(
      src: "https://checkout.stripe.com/checkout.js",
      class: "stripe-button",
      data: {
        key: (ENV['STRIPE_PUBLISHABLE_KEY']).to_s,
        amount: "1000",
        name: "Mikey Microphone",
        description: "How to Enjoy Magic Cards",
        image: "https://stripe.com/img/documentation/checkout/marketplace.png",
        locale: "auto"
      }
    )
  end)
end
