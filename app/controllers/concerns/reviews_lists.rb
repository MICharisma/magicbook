module ReviewsLists
  extend ActiveSupport::Concern

  included do
    rescue_from MixingBoard::Conflict do |error|
      render plain: error.message, status: :conflict
    end
    rescue_from MixingBoard::Unauthorized do |error|
      render plain: error.message, status: :forbidden
    end
  end

  private

  def review_list_content(record)
    return head :unprocessable_content if action_name == "reject" && params[:reason].blank?

    MixingBoard::Review.call(record: record, actor: current_mage, action: action_name,
      revision: params.require(:revision).to_i, status: params.require(:status), internal_reason: params[:reason])
  end
end
