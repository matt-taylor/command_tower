# frozen_string_literal: true

module CommandTower
  class ApplicationMailer < ActionMailer::Base
    FALLBACK_FROM = "from@example.com"

    default from: -> { from_address }
    layout "mailer"

    def self.smtp_from_address
      CredentialResolution.resolve(:smtp).user_name.presence || FALLBACK_FROM
    end

    # The host's configured sender, or the SMTP username when it sets none.
    def from_address
      CommandTower.config.email.from.presence || smtp_from_address
    end

    def smtp_from_address
      self.class.smtp_from_address
    end
  end
end
