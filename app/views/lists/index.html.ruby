output_buffer << ListDirectory.new(current_mage).render_in(self) do |directory|
  directory.examples @examplary if params[:page].blank?
  directory.pinned @prominent
  directory.results @lists, sort: params[:sort]
  directory.seeking_suggestions @suggestion_seeking
  directory.deferred @deferred if @lists.last_page?
end
