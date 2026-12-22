ruby '4.0.10'
source 'https://rubygems.org'

gem "in_ear_monitor", git: "https://github.com/MICharisma/in_ear_monitor.git", ref: "8c5234ec4537fd89f16e2b5720b3e33ac128b611"

git_source(:github) do |repo_name|
  repo_name = "#{repo_name}/#{repo_name}" unless repo_name.include?("/")
  "https://github.com/#{repo_name}.git"
end

gem 'rails', '~> 8.1.4', '>= 8.1.4.1'
gem 'phlex-rails', '~> 3.0'
gem "mixing_board", git: "https://github.com/MICharisma/mixing_board.git", ref: "4d141ad45c528cd874c0e271580a8a46d129b529"
gem 'pg'
gem 'puma'
gem 'aws-sdk-s3', require: false
gem 'sass-rails'
gem 'jbuilder'
gem 'turbo-rails'
gem 'ahoy_matey', '~> 5.5'

gem 'stripe'
gem 'record_tag_helper'

gem 'devise'
gem 'omniauth-google-oauth2'
gem 'omniauth-rails_csrf_protection'
gem 'webauthn'

gem 'cancancan'
gem 'redcarpet'
gem 'actionview-encoded_mail_to'
gem 'attr_default'
gem 'google-analytics-rails'
# gem 'google-webfonts-rails', :github => 'masarakki/google-webfonts-rails', :branch => 'for-rails5'

# gem 'prawn'
# gem 'markdown_prawn', :github => 'vanboom/markdown_prawn'

# gem 'mailersend-ruby'

gem 'solid_queue'
gem 'net-http'

gem 'rollbar'
gem 'oj'

gem 'kaminari'
# gem 'mtg_sdk'
gem 'json'
gem 'awesome_print'
gem 'flag_shih_tzu'

group :development, :test do
  gem 'dotenv-rails'
  gem 'debug', platforms: %i[mri windows]
  gem 'rspec-rails'
  gem 'fabrication'
  gem 'faker'
end

group :development do
  # Access an IRB console on exception pages or by using <%= console %> anywhere in the code.
  gem 'web-console'
  gem 'listen'
  # gem 'spring'
  # gem 'spring-watcher-listen'
end

gem 'tzinfo-data', platforms: %i[windows jruby]

gem "vite_rails", "~> 3.11"

gem "postshiba", git: "https://github.com/postshiba/postshiba-ruby.git", ref: "87c93924549c136c94b0285c8e0ffc7c07c4624c"

gem "stage_direction", git: "https://github.com/MICharisma/stage_direction.git", ref: "b7b4400ad06fa302111bfef8be4b3d02c0fa904e"
gem "simplecov", "~> 1.3", group: :test, require: false
