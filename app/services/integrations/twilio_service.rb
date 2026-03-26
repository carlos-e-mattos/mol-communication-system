module Integrations
  class TwilioService
    def initialize(to:, message:)
      @to = to
      @message = message
    end

    def call
      # Estrutura preparada para integração real com Twilio
      # gem 'twilio-ruby' deve ser adicionada ao Gemfile
      #
      # client = Twilio::REST::Client.new(
      #   ENV['TWILIO_ACCOUNT_SID'],
      #   ENV['TWILIO_AUTH_TOKEN']
      # )
      # client.messages.create(
      #   from: ENV['TWILIO_PHONE_NUMBER'],
      #   to: @to,
      #   body: @message
      # )

      Rails.logger.info "[Twilio] SMS enviado para #{@to} | Mensagem: #{@message}"
      true
    end
  end
end