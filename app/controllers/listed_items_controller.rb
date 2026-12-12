class ListedItemsController < ApplicationController
  load_and_authorize_resource :except => :create
  
  def new
    @list = List.visible_to(current_mage).find(params[:list_id])
  end
  
  def create
    @listed_item = ListedItem.new listed_item_params
    @listed_item.list = List.visible_to(current_mage).find(params[:list_id])
    unless current_mage&.admin? || current_mage == @listed_item.list.mage
      @listed_item.privacy = 'suggested'
    end
    if current_mage&.admin?
      if @listed_item.privacy == 'unreviewed'
        @listed_item.privacy = 'published'
      elsif @listed_item.privacy == 'unreviewed_secret'
        @listed_item.privacy = 'secret'
      end
    end
    @listed_item.save if can? :create, @listed_item
    @replaced_listed_item = @listed_item.list.items_for(current_mage).find_by(id: @listed_item.replacing) if @listed_item.replacing.present?
    ListMailer.suggested(@listed_item.id).deliver_later if @listed_item.privacy == 'suggested' && @listed_item.list.suggestability == 'notify'

    respond_to do |format|
      format.turbo_stream
      format.js
      format.html { redirect_to @listed_item.list }
    end
  end
  
  def edit
    @listed_item = ListedItem.find params[:id]
    if @listed_item.privacy == 'published'
      @listed_item.privacy = 'unreviewed'
    elsif @listed_item.privacy == 'secret'
      @listed_item.privacy = 'unreviewed_secret'
    end
  end
  
  def suggest_revision
    @existing_listed_item = ListedItem.find params[:id]
    list = @existing_listed_item.list
    return head :not_found unless List.visible_to(current_mage).exists?(list.id) && list.items_for(current_mage).exists?(@existing_listed_item.id)
    
    @listed_item = ListedItem.new @existing_listed_item.attributes.slice('designation', 'expression', 'list_id', 'content_type', 'content_id').merge('replacing' => @existing_listed_item.id)
    
    respond_to do |format|
      format.html { render :edit }
      format.js { render :template => 'listed_items/edit.js.erb' }
    end
  end
  
  def update
    @listed_item = ListedItem.find params[:id]
    @was_suggested = @listed_item.suggested?
    if current_mage&.admin?
      @listed_item.attributes = listed_item_params
      if @listed_item.privacy == 'unreviewed'
        @listed_item.privacy = 'published'
      elsif @listed_item.privacy == 'unreviewed_secret'
        @listed_item.privacy = 'secret'
      end
      @listed_item.save
    else
      @listed_item.update listed_item_params
    end

    respond_to do |format|
      format.turbo_stream
      format.js
      format.html { redirect_to @listed_item.list }
    end
  end
  
  def review
    @listed_items = ListedItem.unreviewed
  end
  
  def approve
    @listed_item = ListedItem.find params[:id]
    case @listed_item.privacy
    when 'unreviewed'
      @listed_item.update_attribute :privacy, 'published'
    when 'unreviewed_secret'
      @listed_item.update_attribute :privacy, 'secret'
    end

    respond_to do |format|
      format.turbo_stream
      format.js
      format.html { redirect_to review_listed_items_path }
    end
  end
  
  def reject
    @listed_item = ListedItem.find params[:id]
    @listed_item.update_attribute :privacy, 'rejected'

    respond_to do |format|
      format.turbo_stream
      format.js
      format.html { redirect_to review_listed_items_path }
    end
  end
  
  def move_up
    @listed_item = ListedItem.find params[:id]
    @previous_item = @listed_item.list.listed_items.where(:ordering => @listed_item.ordering - 1).first
    if @previous_item
      position = @listed_item.ordering
      @listed_item.update_attribute :ordering, @previous_item.ordering
      @previous_item.update_attribute :ordering, position
    end

    respond_to do |format|
      format.turbo_stream
      format.js
      format.html { redirect_to @listed_item.list }
    end
  end
  
  def move_down
    @listed_item = ListedItem.find params[:id]
    @next_item = @listed_item.list.listed_items.where(:ordering => @listed_item.ordering + 1).first
    if @next_item
      position = @listed_item.ordering
      @listed_item.update_attribute :ordering, @next_item.ordering
      @next_item.update_attribute :ordering, position
    end

    respond_to do |format|
      format.turbo_stream
      format.js
      format.html { redirect_to @listed_item.list }
    end
  end
  
  def paragraphs_for
    @books = Book.all
    @editions = @books.map &:current_edition
    @paragraphs = @editions.compact.map(&:paragraphs).flatten.sort_by &:text
  end
  
  def listed_item_params
    attributes = params.require(:listed_item).permit(:designation, :expression, :content_type, :content_id, :ordering, :privacy, :replacing)
    unless current_mage&.admin?
      requested = attributes[:privacy].presence || @listed_item&.privacy
      case requested
      when 'published', ListedItem.privacies[:published] then attributes[:privacy] = 'unreviewed'
      when 'secret', ListedItem.privacies[:secret] then attributes[:privacy] = 'unreviewed_secret'
      end
    end
    attributes
  end
end
