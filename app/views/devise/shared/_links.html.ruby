output_buffer << Phlex::HTML.render_in(self) do |html|
  html.nav(class: "auth-links", aria: { label: "Other account options" }) do
    if controller_name != 'sessions'
      concat link_to 'Log in', new_session_path(resource_name)
    end
    if devise_mapping.registerable? && controller_name != 'registrations'
      concat link_to 'Sign up', new_registration_path(resource_name)
    end
    if devise_mapping.recoverable? && controller_name != 'passwords' && controller_name != 'registrations'
      concat link_to 'Forgot your password?', new_password_path(resource_name)
    end
    if devise_mapping.confirmable? && controller_name != 'confirmations'
      concat link_to "Didn't receive confirmation instructions?", new_confirmation_path(resource_name)
    end
    if devise_mapping.lockable? && resource_class.unlock_strategy_enabled?(:email) && controller_name != 'unlocks'
      concat link_to "Didn't receive unlock instructions?", new_unlock_path(resource_name)
    end
  end
end
