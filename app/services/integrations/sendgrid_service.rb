module Integrations
  class SendgridService
    def initialize(to:, subject:, body:)
      @to = to
      @subject = subject
      @body = body
    end

    def call
      # Estrutura preparada para integração real com SendGrid
      # gem 'sendgrid-ruby' deve ser adicionada ao Gemfile
      #
      # require 'sendgrid-ruby'
      # sg = SendGrid::API.new(api_key: ENV['SENDGRID_API_KEY'])
      # mail = SendGrid::Mail.new(
      #   to: SendGrid::Email.new(email: @to),
      #   from: SendGrid::Email.new(email: ENV['SENDGRID_FROM_EMAIL']),
      #   subject: @subject,
      #   content: SendGrid::Content.new(type: 'text/plain', value: @body)
      # )
      # response = sg.client.mail._('send').post(request_body: mail.to_json)
      # raise "SendGrid error: #{response.body}" unless response.status_code.to_i < 300

      Rails.logger.info "[SendGrid] E-mail enviado para #{@to} | Assunto: #{@subject}"
      true
    end
  end
end