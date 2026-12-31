require "command_tower"

=begin
This configuration files lists all the configuration options available.
To change the default value, uncomment the line and change the value.
Please take note: Values set as `=` to a config variable are the current default values when none is assigned
=end

CommandTower.configure do |config|
  # Remove Secret after it is found as invalid: [TrueClass, FalseClass]
  # config.delete_secret_after_invalid = true

  # #########################
  # #                       #
  # #########  Jwt  #########
  # #                       #
  # #########################
  # ## JWT is the basis for Authorization and Authentication for this Engine. HMAC is the only support algorithm

  # Default TTL on how long the token is valid for: [ActiveSupport::Duration]
  # config.jwt.ttl = 7.days

  # HMAC is the only algorithm supported. This is the secret key to encrypt he JWT token: [String]
  # config.jwt.hmac_secret = ENV.fetch("SECRET_KEY_BASE","Thi$IsASeccretIwi::CH&ang3")

  # ### Block to configure Cookie ###
  # HttpOnly cookie configuration for JWT token persistence
  # When using the block, the enabled flag will automatically get set to true
  # config.jwt.with_cookie do |cookie_config|
    # Enable HttpOnly cookie support for JWT tokens. When disabled, cookies are never set, read, or refreshed: [TrueClass, FalseClass]
    # cookie_config.enabled = false

    # Name of the JWT cookie: [String]
    # cookie_config.name = "ct_jwt"

    # SameSite attribute for the cookie (:lax, :strict, or :none): [Symbol]
    # cookie_config.same_site = :lax

    # Secure flag for the cookie (HTTPS only). Defaults to false in development, true in production: [TrueClass, FalseClass]
    # cookie_config.secure = false

    # HttpOnly flag for the cookie (prevents JavaScript access): [TrueClass, FalseClass]
    # cookie_config.httponly = true

    # Path for the cookie: [String]
    # cookie_config.path = "/"

    # Domain for the cookie (nil means host-only): [String, NilClass]
    # cookie_config.domain = ""

    # Time to live for the cookie (defaults to JWT TTL): [ActiveSupport::Duration]
    # cookie_config.ttl = 7.days

    # ### Block to configure Csrf ###
    # Double-submit CSRF protection configuration for cookie-authenticated requests
    # When using the block, the enabled flag will automatically get set to true
    # cookie_config.with_csrf do |csrf_config|
      # Enable double-submit CSRF protection for cookie-authenticated requests: [TrueClass, FalseClass]
      # csrf_config.enabled = false

      # Name of the CSRF token cookie (must NOT be HttpOnly): [String]
      # csrf_config.cookie_name = "ct_csrf"

      # Name of the CSRF token header: [String]
      # csrf_config.header_name = "X-CSRF-Token"

      # Rotate CSRF token on login: [TrueClass, FalseClass]
      # csrf_config.rotate_on_login = true

      # Rotate CSRF token when JWT token is reset: [TrueClass, FalseClass]
      # csrf_config.rotate_on_reset = true

      # SameSite attribute for CSRF cookie (nil inherits from JWT cookie): [Symbol, NilClass]
      # csrf_config.same_site = 

      # Secure flag for CSRF cookie (nil inherits from JWT cookie): [TrueClass, FalseClass, NilClass]
      # csrf_config.secure = 

      # Path for the CSRF cookie (nil inherits from JWT cookie): [String, NilClass]
      # csrf_config.path = ""

      # Domain for the CSRF cookie (nil inherits from JWT cookie): [String, NilClass]
      # csrf_config.domain = ""

      # Time to live for the CSRF cookie: [ActiveSupport::Duration]
      # csrf_config.ttl = 7.days
    # end
  # end

  # ###########################
  # #                         #
  # #########  Login  #########
  # #                         #
  # ###########################
  # ## Definition of Login Strategies.

  # ### Block to configure Plain Text ###
  # Login strategy for plain text authentication via User/Password combination
  # When using the block, the enable flag will automatically get set to true
  # config.login.with_plain_text do |plain_text_config|
    # Login Strategy for User/Password. By default, this is enabled: [FalseClass, TrueClass]
    # plain_text_config.enable = true

    # ### Block to configure Lockable ###
    # Enable and change Lockable for User/Password Login strategy.
    # When using the block, the enable flag will automatically get set to true
    # plain_text_config.with_lockable do |lockable_config|
      # Disabled by default. When enabled, this adds an additional level of support for brute force attacks on User/Password Logins: [FalseClass, TrueClass]
      # lockable_config.enable = false

      # Max failed password attempts before additional verification on account is required.: [Integer]
      # lockable_config.password_attempts = 10
    # end

    # ### Block to configure Email Verify ###
    # Enable and change Email Verification for User/Password Login strategy.
    # When using the block, the enable flag will automatically get set to true
    # plain_text_config.with_email_verify do |email_verify_config|
      # Email Verify will help ensure that users emails are valid by requesting a verify code. By default this is enabled: [FalseClass, TrueClass]
      # email_verify_config.enable = true

      # Strategy allows user to set time before email verification is required. After time has expired, usage of API is no longer valid until email has been verified. Up until this time, the Login Strategy will allow usage of the API. Default time is set to 0 minutes: [ActiveSupport::Duration]
      # email_verify_config.verify_email_required_within = 0.minutes

      # When the email verification is sent, how long will that code be valid for. By default, this is set to 10 minutes: [ActiveSupport::Duration]
      # email_verify_config.verify_code_link_required_within = 10.minutes

      # When the email verification is sent, how long will that code be valid for. By default, this is set to 10 minutes: [ActiveSupport::Duration]
      # email_verify_config.verify_code_link_valid_for = 10.minutes

      # The length of the verify code sent via email.: [Integer]
      # email_verify_config.verify_code_length = 6

      # Custom template name to use for the email verification email. Allows using a different view template without creating a custom mailer class. The template should be located at app/views/command_tower/email_verification_mailer/{template_name}.html.erb. Defaults to 'verify_email': [String, NilClass]
      # email_verify_config.custom_template_name = ""
    # end

    # ### Block to configure Password Reset ###
    # Enable and change Password Reset for User/Password Login strategy.
    # When using the block, the enabled flag will automatically get set to true
    # plain_text_config.with_password_reset do |password_reset_config|
      # Password reset feature allows users to request password reset via email. By default this is enabled: [FalseClass, TrueClass]
      # password_reset_config.enabled = true

      # When the password reset token is sent, how long will that token be valid for. By default, this is set to 1 hour: [ActiveSupport::Duration]
      # password_reset_config.token_valid_for = 10.minutes

      # The length of the password reset token sent via email.: [Integer]
      # password_reset_config.token_length = 32

      # Custom template name to use for the password reset email. Allows using a different view template without creating a custom mailer class. The template should be located at app/views/command_tower/password_reset_mailer/{template_name}.html.erb. Defaults to 'reset_password': [String, NilClass]
      # password_reset_config.custom_template_name = ""

      # When enabled, requires users to provide both token and email when validating or resetting password. This adds an additional security layer to prevent brute force attacks. Defaults to false for backward compatibility.: [FalseClass, TrueClass]
      # password_reset_config.require_email = false

      # The path (not full URL) to the frontend reset password page. This path will be appended to CommandTower.config.app.composed_url to form the full URL. Used in email template for the reset link. Defaults to '/reset-password': [String]
      # password_reset_config.reset_password_path = "/reset-password"
    # end

    # Max Length for Password: [Integer]
    # plain_text_config.password_length_max = 64

    # Min Length for Password: [Integer]
    # plain_text_config.password_length_min = 8

    # Max Length for Email: [Integer]
    # plain_text_config.email_length_max = 254

    # Min Length for Email: [Integer]
    # plain_text_config.email_length_min = 3

    # Files of common passwords to reject, one per line (.gz files are gunzipped): [Array]
    # plain_text_config.password_blocklist_paths = [CommandTower::PasswordPolicy::Blocklist::DEFAULT_PATH]
  # end

  # ################################
  # #                              #
  # #########  Credentials  ########
  # #                              #
  # ################################
  # ## Deployment provider credentials (Credential Resolution). Typed per provider.
  # ## Prefer config.credentials.* over ENV for explicit host supply.
  # ## Default ENV fallback: TWILIO_ACCOUNT_SID / TWILIO_AUTH_TOKEN, GMAIL_USER_NAME / GMAIL_PASSWORD.
  # ## Optional: CommandTower.credential_resolver = MyResolver.new

  # config.credentials.twilio.account_sid = ""
  # config.credentials.twilio.auth_token = ""
  # config.credentials.smtp.user_name = ""
  # config.credentials.smtp.password = ""

  # ###########################
  # #                         #
  # #########  Email  #########
  # #                         #
  # ###########################
  # ## Non-secret Email / SMTP behavior (ActionMailer knobs). SMTP credentials: config.credentials.smtp.* above.

  # config.email.port = 587

  # SMTP address for email. Defaults to smtp.gmail.com: [String]
  # config.email.address = "smtp.gmail.com"

  # Authentication type for email: [String]
  # config.email.authentication = "plain"

  # config.email.enable_starttls_auto = true

  # config.email.delivery_method = :smtp

  # config.email.perform_deliveries = true

  # config.email.raise_delivery_errors = true

  # Sender (From) of every CommandTower email, name and address together, such as "My App <no-reply@example.com>". Left empty, From is the SMTP username: [String]
  # config.email.from = ""

  # ##############################
  # #                            #
  # ########  Messaging  #########
  # #                            #
  # ##############################
  # ## Platform testing/development execution override (NOT provider configuration).
  # ## When true, Execution selects FakeAdapter for any channel.
  # ## Separate from config.messaging.sms.adapter / pushover.adapter.
  # ## Precedence: injected executor → allow_fake_adapter → normal provider selection.
  # ## Default false (fail-closed). Do not enable in production.
  # config.messaging.allow_fake_adapter = false

  # Fictional postal address so the sample promotional type passes the seal check.
  config.messaging.compliance.postal_address = "100 Example Street, Suite 200, Springfield, ST 00000"

  # config.messaging.sms.adapter = "disabled"
  # config.messaging.pushover.adapter = "disabled"
  # Expo Push (Messaging channel "push"). access_token optional (Bearer only when set).
  # config.messaging.expo.adapter = "disabled"
  # config.messaging.expo.access_token = ""
  # Host push sounds (System Default, id "default", is built in and needs no asset):
  # config.messaging.sounds = [{ id: "chime", label: "Chime", asset: "chime.wav" }]

  # Home notices sample: enabled for the dummy host with three fictional notices (app/messages).
  # ClassCanceledNotice is a linked delivery (`composer :message`) over the `class_canceled` type above.
  config.home_notices.enabled = true
  config.home_notices.notices = %w[StudioTipsNotice ClassCanceledNotice TermsUpdateNotice]
  # The built-in ct.update_app campaign stays on (the default) except in the test suite, whose
  # selection specs count candidates; the update_app specs switch it on explicitly.
  config.home_notices.update_app_campaign = !Rails.env.test?

  # ##############################
  # #                            #
  # #########  Username  #########
  # #                            #
  # ##############################
  # ## Username configuration for the app

  # ### Block to configure Realtime Username Check ###
  # Adds components to check if the username is available in real time
  # When using the block, the enable flag will automatically get set to true
  # config.username.with_realtime_username_check do |realtime_username_check_config|
    # Enable Controller method for checking Real time username availability: [FalseClass, TrueClass]
    # realtime_username_check_config.enable = true

    # Local Cache store. Instantiated before fork: [ActiveSupport::Cache::MemoryStore, ActiveSupport::Cache::FileStore]
    # realtime_username_check_config.local_cache = ActiveSupport::Cache::MemoryStore

    # TTL on local cache data before data is invalidated and upstream is queried: [ActiveSupport::Duration]
    # realtime_username_check_config.local_cache_ttl = 1.minutes
  # end

  # Min Length for Username: [Integer]
  # config.username.username_length_min = 4

  # Max Length for Username: [Integer]
  # config.username.username_length_max = 32

  # Regex for username.: [Regexp]
  # config.username.username_regex = Regexp.new("/Aw{4,32}z/")

  # Max Length for Username: [String]
  # config.username.username_failure_message = "Username length must be between 4 and 32. Must contain only letters and/or numbers"

  # Host flag: users may set their own username. Served by the identity policy as username.selfService: [FalseClass, TrueClass]
  # config.username.self_service = false

  # Allow a user who already has a username to change it. Served as username.selfChange: [FalseClass, TrueClass]
  # config.username.self_change = false

  # Post-signup username step: `after_signup` or `off`. Served as username.prompt: [String]
  # config.username.prompt = "after_signup"

  # #################################
  # #                               #
  # #########  Application  #########
  # #                               #
  # #################################
  # ## General configurations for the application. Primarily include application specific names, URL's, etc

  # The default name of the application: [String]
  # config.application.app_name = # Auto Populates to the name of the application

  # Server-bound host/product identity for CT-generic user-scoped state. Not client-supplied.: [String]
  config.application.host_key = "command_tower"

  # Image host used by the email preview fixtures (UiDocumentPreview).
  config.ui.image_hosts = ["img.example.com"]

  # The name of the application to use in communications like SMS or Email: [String]
  # config.application.communication_name = config.application.app_name

  # When composing SSO's or verification URL's, this is the URL for the application: [String]
  # config.application.url = "http://localhost"

  # When composing SSO's or verification URL's, this is the PORT for the application: [String, NilClass]
  # config.application.port = ""

  # The fully composed URL including the port number when needed. This Config variable is not needed as it is composed of the `url` and `port` composed values: [String]
  # config.application.composed_url = # Composed String of the URL and PORT. Override this with caution

  # ###################################
  # #                                 #
  # #########  Authorization  #########
  # #                                 #
  # ###################################
  # ## Authorization via rbac configurations

  # The default Group Roles defined by this engine.: [TrueClass, FalseClass]
  # config.authorization.rbac_default_groups = true

  # If defined, this config points to the users YAML file defining RBAC group roles.: [String]
  # config.authorization.rbac_group_path = Rails.root.join("config","rbac_groups.yml")

  # ##########################
  # #                        #
  # #########  User  #########
  # #                        #
  # ##########################
  # ## User configuration for the app. Includes what to display and what attributes can be changed

  # On top of the default attributes to change, this adds additional values for the user to change on their account: [Array]
  # config.user.additional_attributes_for_change = []

  # [Not Recommended for change] Default attributes that are allowed to change: [Array]
  # config.user.default_attributes_for_change = email first_name last_name username verifier_token

  # [Not Recommended for change] Default attributes that are shown to the user: [Array]
  # config.user.default_attributes = email first_name last_name username verifier_token created_at email_validated id last_known_timezone roles

  # ###########################
  # #                         #
  # #########  Admin  #########
  # #                         #
  # ###########################
  # ## Admin configuration for the app

  # Allow Admin Capabilities for the application. By default, this is enabled: [FalseClass, TrueClass]
  # config.admin.enable = true

  # ################################
  # #                              #
  # #########  Pagination  #########
  # #                              #
  # ################################
  # ## Pagination configuration for the app

  # Default Limit for pagination return when not present on service or query/body. Negative values are treated like no limit: [Integer]
  # config.pagination.limit = 10

  # #########################
  # #                       #
  # #########  Otp  #########
  # #                       #
  # #########################
  # ## One Time Password generation is used for ease in quickly validating a users actions. This is good for short term validation requirements as opposed to UserSecrets

  # The length of time a code is good for: [ActiveSupport::Duration]
  # config.otp.default_code_interval = 30.seconds

  # The default length of the OTP. Used when one not provided: [Integer]
  # config.otp.default_code_length = 6

  # The size of each users base32 Secret value generated: [Integer]
  # config.otp.secret_code_length = 32

  # The length of each backup code for User: [Integer]
  # config.otp.backup_code_length = 32

  # The number of backup codes that get generated: [Integer]
  # config.otp.backup_code_count = 10

  # Sometimes a user is just a tad slow. This allows a small drift behind to allow codes within drift to be accepted: [ActiveSupport::Duration]
  # config.otp.allowed_drift_behind = 15.seconds

  config.registry.admin_workspace.tool :dummy_admin_example do |tool|
    tool.label = "Dummy example"
    tool.description = "Example host Admin tool for registry and manifest proofs."
    tool.route = "/admin/dummy-example"
    tool.group = :operations
    tool.sort_order = 900
    tool.required_entity = :dummy_admin_example
    tool.icon = "beaker"
  end

  # Host-additive principal capability proof (1:1 with host RBAC entity).
  config.registry.principal_capabilities.capability :dummy_admin_example

  # Experience-state keys used by the existing specs. Owner :fixture so the per-example
  # host reset (reset_host_definitions!) leaves them registered.
  config.registry.experience_states.register "welcome", scope_types: %w[example_scope], owner: :fixture

  # Client-version-compatibility: observe-mode web floor proof. Observe mode
  # never blocks requests; this only exercises boot validation and the
  # non-blocking evaluation/logging path for the dummy host.
  config.registry.client_compatibility.mode = :observe
  config.registry.client_compatibility.platform :web do |platform|
    platform.minimum = "1.0.0"
    platform.recommended = "1.0.0"
  end
end

# Sample message types for the dummy host. Definitions live in app/messages and are named by
# string, so registration does not depend on autoload order. Sealing runs after initialization
# because it constantizes them. `promotional_announcement` uses the platform
# `AnnouncementDefinition`, which the admin announcement endpoint fills from its title and body.
#
# `to_prepare` (not `after_initialize`) because the registry is autoloaded: a development code
# reload builds a fresh empty registry, and only `to_prepare` runs again to refill it.
Rails.application.config.to_prepare do
  types = CommandTower::Messaging::NotificationTypes
  next if types::Registry.instance.sealed?

  shared = { inbox_available: true, user_configurable: true, mandatory: false,
             category_key: "studio", category_label: "Studio", category_order: 10 }
  both = ->(channels) { { "channels" => channels.index_with { true }, "inbox" => true } }

  [
    { key: "class_canceled", label: "Class canceled", type_order: 10, message: "ClassCanceled",
      allowed_channels: %w[email push sms pushover], default_channels: %w[email push],
      default_preference_state: both.call(%w[email push]) },
    { key: "membership_renewal", label: "Membership renewal", type_order: 20, message: "MembershipRenewal",
      allowed_channels: %w[email push], default_channels: %w[email],
      default_preference_state: both.call(%w[email]) },
    { key: "class_reminder", label: "Class reminder", type_order: 30, message: "ClassReminder",
      allowed_channels: %w[push sms], default_channels: %w[push],
      default_preference_state: both.call(%w[push]) },
    { key: "check_in_ready", label: "Check-in ready", type_order: 40, message: "CheckInReady",
      allowed_channels: %w[email], default_channels: %w[email],
      default_preference_state: both.call(%w[email]) },
    { key: "promotional_announcement", label: "Promotional announcement", type_order: 50,
      message: "CommandTower::Messaging::AnnouncementDefinition",
      allowed_channels: %w[email], default_channels: %w[email],
      default_preference_state: both.call(%w[email]) }
  ].each do |attributes|
    types.register(CommandTower::Messaging::NotificationTypes::Declaration.build(**shared, **attributes))
  end
  types.seal
end