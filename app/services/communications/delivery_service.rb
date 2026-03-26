module Communications
  class DeliveryService
    def initialize(communication)
      @communication = communication
      @client = communication.client
    end

    def call
      return unless @communication.pending?

      begin
        case @communication.communication_type
        when 'email'
          send_via_sendgrid
        when 'sms'
          send_via_twilio
        end
        
        @communication.update!(status: :sent)
      rescue StandardError => e
        @communication.update!(status: :failure)
        Rails.logger.error "Erro no envio da comunicação #{@communication.id}: #{e.message}"
      end
    end

    private

    def send_via_sendgrid
      Integrations::SendgridService.new(
        to: @client.email,
        subject: "Comunicação MOL",
        body: @communication.content
      ).call
    end

    def send_via_twilio
      Integrations::TwilioService.new(
        to: @client.phone,
        message: @communication.content
      ).call
    end
  end
end