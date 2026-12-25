require 'rails_helper'

RSpec.describe ListedItemsController, type: :controller do
  render_views

  let!(:mage) do
    Mage.create!(
      email: 'listed-items-controller@example.com',
      password: 'password123',
      password_confirmation: 'password123',
      confirmed_at: Time.current
    )
  end
  let!(:list) { List.create!(mage: mage, name: 'Controller Turbo list') }
  let!(:featured_book) { create_featured_book! }

  before { sign_in mage }

  it "rejects stale decisions and records an independent rejection on the revised item" do
    item = list.listed_items.create!(designation: "Green mana", privacy: "unreviewed")
    item.update!(designation: "Blue mana")
    sign_out mage
    sign_in Mage.create!(role: :admin, email: "scribe@example.com", password: "password123", confirmed_at: Time.current)
    put :reject, params: { id: item.id, revision: 1, status: "unreviewed", reason: "Missing context" }
    expect(response).to have_http_status(:conflict)
    expect(item.reload).to be_unreviewed
    put :reject, params: { id: item.id, revision: 2, status: "unreviewed", reason: "Missing context" }
    expect(item.reload).to be_rejected
    expect(MixingBoard::Decision.where(subject: item).sole.internal_reason).to eq("Missing context")
  end

  it 'keeps owner submissions and edits pending until review' do
    post :create, params: { list_id: list.to_param, listed_item: { designation: 'Forest', privacy: 'published' } }
    item = list.listed_items.sole
    expect(item).to be_unreviewed
    expect(list.items_for(nil)).to be_empty
    expect(list.ordered_items.for_invitees).to be_empty
    item.update!(privacy: :published)
    patch :update, params: { id: item.id, listed_item: { designation: 'Swamp' } }
    expect(item.reload).to be_unreviewed
  end

  it 'renders the new item form in the matching Turbo Frame' do
    get :new, params: { list_id: list.to_param }

    expect(response).to have_http_status(:ok)
    expect(response.body).to include("<turbo-frame id=\"#{ActionView::RecordIdentifier.dom_id(list, :new_item_adder_for)}\"")
    expect(response.body).to include('form_for_listed_item')
  end

  it 'creates an item with a Turbo Stream response that refreshes the list and add form' do
    expect do
      post :create,
           params: { list_id: list.to_param, listed_item: { designation: 'Turbo item', privacy: 'draft' } },
           format: :turbo_stream
    end.to change(ListedItem, :count).by(1)

    expect(response).to have_http_status(:ok)
    expect(response.media_type).to eq(Mime[:turbo_stream].to_s)
    expect(ListedItem.order(:created_at).last.list).to eq(list)
    expect(response.body).to include("target=\"#{ActionView::RecordIdentifier.dom_id(list, :listed_items_in)}\"")
    expect(response.body).to include("target=\"#{ActionView::RecordIdentifier.dom_id(list, :new_item_adder_for)}\"")
  end

  it 'keeps a nested list the editor cannot open selected without naming it' do
    other = Mage.create!(email: 'other-mage@example.com', password: 'password123', confirmed_at: Time.current)
    secret = List.create!(mage: other, name: 'Secret tech', privacy: :secret)
    List.create!(mage: mage, name: 'My draft', privacy: :draft)
    item = list.listed_items.create!(designation: 'Combo pieces', content: secret)
    get :edit, params: { id: item.id }

    options = response.parsed_body.css('#listed_item_content_id option')
    expect(options.find { |option| option['selected'] }.to_h).to include('value' => secret.id)
    expect(options.map(&:text)).to include('Private list', 'My draft')
    expect(response.body).not_to include('Secret tech')
  end

  context 'when signed out' do
    let!(:notify_list) { List.create!(mage: mage, name: 'Suggestions list', privacy: :published, suggestability: :notify) }

    before { sign_out mage }

    it 'replaces a published item with the revision form for a JavaScript request' do
      item = notify_list.listed_items.create!(designation: "Jace's choice", privacy: :published)
      get :suggest_revision, params: { id: item.id }, format: :js, xhr: true

      expect(response.media_type).to eq(Mime[:js].to_s)
      expect(response.body).to include("$('#listed_item_#{item.id}').replaceWith(", 'listed_item_designation')
      expect(response.body).to include("$(document).trigger('list_item_adder_shown')")
    end

    it 'does not show an unreviewed item in the suggestion form' do
      pending = notify_list.listed_items.create!(designation: 'New deck idea', privacy: :unreviewed)
      get :suggest_revision, params: { id: pending.id }
      expect(response).to have_http_status(:not_found)
      expect(response.body).not_to include(pending.designation)
    end

    it 'accepts an anonymous suggestion with a slugged list param without crashing' do
      expect do
        post :create,
             params: { list_id: notify_list.to_param, listed_item: { designation: 'Suggested item', privacy: 'suggested' } },
             format: :turbo_stream
      end.to change(ListedItem, :count).by(1)

      expect(response).to have_http_status(:ok)
      expect(response.media_type).to eq(Mime[:turbo_stream].to_s)
      created_item = ListedItem.order(:created_at).last
      expect(created_item.list).to eq(notify_list)
      expect(created_item.privacy).to eq('suggested')
      expect(response.body).to include("target=\"#{ActionView::RecordIdentifier.dom_id(notify_list, :listed_items_in)}\"")
    end
  end
end
