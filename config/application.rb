require_relative "boot"

require "rails"
require "active_model/railtie"
require "active_record/railtie"
require "action_controller/railtie"

Bundler.require(*Rails.groups)

module InternshipApiSchemaTask
  class Application < Rails::Application
    config.load_defaults 7.1
    config.api_only = true

    config.x.auth_salt = ENV.fetch("SECRET_SALT", "secret_salt")
  end
end
