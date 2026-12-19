# frozen_string_literal: true

class Reading::Preview < Reading::Chapter
  private

  def paragraph_text(paragraph)
    super
    wwemc_purchase "Purchase book for #{@book.formatted_price}", @book
  end
end
