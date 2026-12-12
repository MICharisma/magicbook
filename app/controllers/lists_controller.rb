class ListsController < ApplicationController
  load_and_authorize_resource :except => :faq
  
  def new
    @list = List.new
  end
  
  def create
    @list = List.new list_params
    @list.mage = current_mage
    if @list.save
      redirect_to @list
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  def show
    return head :not_found unless List.visible_to(current_mage).exists?(@list.id)

    @listed_items = @list.items_for(current_mage)
    if params[:sort] == 'alpha'
      @listed_items = @listed_items.sort_by { |listed_item| listed_item.plaintext_name }
    end
    @html_title = @list.name
  end
  
  def edit
    @list = List.find params[:id]
    if @list.privacy == 'published'
      @list.privacy = 'unreviewed'
    elsif @list.privacy == 'secret'
      @list.privacy = 'unreviewed_secret'
    end
  end
  
  def update
    @list = List.find params[:id]
    if @list.update list_params
      respond_to do |format|
        format.turbo_stream { head :no_content }
        format.html { redirect_to @list }
      end
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  def index
    if params[:sort] == 'alpha'
      sorting_scope = :alphabetical
    elsif params[:sort] == 'recent'
      sorting_scope = :recent
    else
      sorting_scope = :randomized
    end
    visible = List.visible_to(current_mage).public_send(sorting_scope)
    @examplary = visible.examplary
    @prominent = visible.prominent
    @suggestion_seeking = visible.suggestion_seeking
    @deferred = visible.deferred
    @lists = visible
    @lists = @lists - (@examplary + @prominent + @suggestion_seeking + @deferred)
    @lists = Kaminari.paginate_array(@lists).page(params[:page]).per(27)
  end
  
  def review
    @lists = List.unreviewed
  end
  
  def approve
    @list = List.find params[:id]
    case @list.privacy
    when 'unreviewed'
      @list.update_attribute :privacy, 'published'
    when 'unreviewed_secret'
      @list.update_attribute :privacy, 'secret'
    end

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to review_lists_path }
    end
  end
  
  def reject
    @list = List.find params[:id]
    @list.update_attribute :privacy, 'rejected'

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to review_lists_path }
    end
  end
  
  def list_params
    attributes = params.require(:list).permit(:name, :description, :mode, :privacy, :suggestability)
    attributes[:pin] = params[:list][:pin] if current_mage&.admin? && params[:list].key?(:pin)
    unless current_mage&.admin?
      requested = attributes[:privacy].presence || @list&.privacy
      case requested
      when 'published', List.privacies[:published] then attributes[:privacy] = 'unreviewed'
      when 'secret', List.privacies[:secret] then attributes[:privacy] = 'unreviewed_secret'
      end
    end
    attributes
  end
end
