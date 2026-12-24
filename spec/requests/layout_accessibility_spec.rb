require "rails_helper"

RSpec.describe "Layout accessibility", type: :request do
  before do
    allow(Book).to receive(:featured).and_return(Fabricate(:book, title: "Ways We Mage"))
  end

  it "renders html lang='en', a skip link, and one main#main-content on the library page" do
    get root_path
    expect(response).to have_http_status(:ok)

    document = Nokogiri::HTML(response.body)
    expect(document.at_css("html")["lang"]).to eq("en")
    expect(document.at_css("a.skip-link")["href"]).to eq("#main-content")
    expect(document.css("main").size).to eq(1)
    expect(document.at_css("main#main-content")["tabindex"]).to eq("-1")
  end

  it "wraps legacy views without a main element in a single main#main-content" do
    get lists_path
    expect(response).to have_http_status(:ok)

    document = Nokogiri::HTML(response.body)
    expect(document.at_css("html")["lang"]).to eq("en")
    expect(document.at_css("a.skip-link")["href"]).to eq("#main-content")
    expect(document.css("main").size).to eq(1)
    expect(document.at_css("main#main-content")["tabindex"]).to eq("-1")
  end
end
