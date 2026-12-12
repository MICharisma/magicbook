class TagProposalsController < ApplicationController
  include ReviewsLists
  load_and_authorize_resource

  def approve
    decide
  end

  def reject
    decide
  end

  private

  def decide
    review_list_content(@tag_proposal)
    return if performed?

    respond_to do |format|
      format.turbo_stream { render turbo_stream: turbo_stream.remove(helpers.dom_id(@tag_proposal, :approval_interface_for)) }
      format.html { redirect_to review_lists_path, status: :see_other }
    end
  end
end
