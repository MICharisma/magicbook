output_buffer << Landings::FontGuide.new.render_in(self) do |guide|
  guide.preview do
    guide.beleren
    guide.beleren_styles
    guide.comparison
  end
  guide.preview do
    guide.fondamento
    guide.fondamento_styles
  end
  guide.other_fonts selected_fonts
end
