if StageDirection::Staging.enabled?
  StageDirection::Staging.configure do |request|
    request.env["warden"]&.user(:mage)&.admin?
  end
end
