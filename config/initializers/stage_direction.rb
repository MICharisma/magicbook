if StageDirection::Staging.enabled?
  StageDirection.settings.site_name = "Ways We Mage"
  StageDirection.settings.stylesheet = Rails.root.join("config/stage_direction.css").read

  StageDirection::Staging.configure do |request|
    request.env["warden"]&.user(:mage)&.admin?
  end
end
