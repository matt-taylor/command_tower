# frozen_string_literal: true

require "mail"

module CommandTower
  module Configuration
    module Email
      class Config < ::CommandTower::Configuration::Base
        include ClassComposer::Generator

        ASSIGNMENT = Proc.new do |key, value|
          hash = Rails.configuration.action_mailer.smtp_settings ||= {}
          Rails.configuration.action_mailer.smtp_settings = hash.merge({key => value})
        end

        ACTION_MAILER = Proc.new do |key, value|
          Rails.configuration.action_mailer.public_send(:"#{key}=", value)
        end

        # Blank (use the SMTP username), or exactly one address that has a domain.
        SENDER_VALIDATOR = Proc.new do |value|
          next true if value.blank?

          addresses = Mail::AddressList.new(value).addresses
          addresses.one? && addresses.first.domain.present?
        rescue Mail::Field::ParseError
          false
        end

        add_composer :port,
          allowed: Integer,
          default: 587,
          &ASSIGNMENT

        add_composer :address,
          desc: "SMTP address for email. Defaults to smtp.gmail.com",
          allowed: String,
          default: "smtp.gmail.com",
          &ASSIGNMENT

        add_composer :authentication,
          desc: "Authentication type for email",
          allowed: String,
          default: "plain",
          &ASSIGNMENT

        add_composer :enable_starttls_auto,
          allowed: [TrueClass, FalseClass],
          default: true,
          &ASSIGNMENT

        add_composer :delivery_method,
          allowed: Symbol,
          default: Rails.env.test? ? :test : :smtp,
          &ACTION_MAILER

        add_composer :perform_deliveries,
          allowed: [TrueClass, FalseClass],
          default: true,
          &ACTION_MAILER

        add_composer :raise_delivery_errors,
          allowed: [TrueClass, FalseClass],
          default: true,
          &ACTION_MAILER

        add_composer :from,
          desc: "Sender (From) of every CommandTower email, name and address together, " \
                "such as \"My App <no-reply@example.com>\". Left empty, From is the SMTP username",
          allowed: String,
          default: "",
          default_shown: '""',
          validator: SENDER_VALIDATOR,
          invalid_message: "Must be one address with an optional name, such as \"My App <no-reply@example.com>\". " \
                           "Quote a name that contains a comma."

        # Non-secret Gmail SMTP behavior helper. Credentials: config.credentials.smtp.* or ENV.
        def gmail!(
          port: 587,
          address: "smtp.gmail.com",
          authentication: "plain",
          enable_starttls_auto: true
        )
          method(:port=).call(port)
          method(:address=).call(address)
          method(:authentication=).call(authentication)
          method(:enable_starttls_auto=).call(enable_starttls_auto)
        end
      end
    end
  end
end
