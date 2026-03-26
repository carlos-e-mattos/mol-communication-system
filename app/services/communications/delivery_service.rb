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
      Rails.logger.info "Enviando E-mail para #{@client.email} via SendGrid..."
    end

    def send_via_twilio
      Rails.logger.info "Enviando SMS para #{@client.phone} via Twilio..."
    end
  end
end