# frozen_string_literal: true

# Including group defines `deliver_mail`, which delivers one email.
RSpec.shared_examples "a mailer with a configurable sender" do
  let(:from_header) { ActionMailer::Base.deliveries.last[:from] }
  let(:sender) { "" }

  around do |example|
    smtp = CommandTower.config.credentials.smtp
    previous = [CommandTower.config.email.from, smtp.user_name, smtp.password]
    CommandTower.config.email.from = sender
    smtp.user_name = "smtp-login@example.com"
    smtp.password = "secret"
    example.run
  ensure
    CommandTower.config.email.from, smtp.user_name, smtp.password = previous
  end

  before do
    ActionMailer::Base.deliveries.clear
    deliver_mail
  end

  context "when config.email.from is set" do
    let(:sender) { "Pat's App <no-reply@example.com>" }

    it "sends from the configured name and address" do
      expect(from_header).to have_attributes(addresses: ["no-reply@example.com"], display_names: ["Pat's App"])
    end
  end

  context "when config.email.from is not set" do
    it "sends from the SMTP username" do
      expect(from_header.value).to eq("smtp-login@example.com")
    end
  end
end
