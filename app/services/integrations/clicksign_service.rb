module Integrations
  class ClicksignService
    def initialize(document_path:, signers:)
      @document_path = document_path
      @signers = signers
    end

    def create_signature_request
      # Estrutura preparada para integração real com Clicksign
      # Documentação: https://developers.clicksign.com
      #
      # response = Faraday.post("#{ENV['CLICKSIGN_API_URL']}/api/v1/documents") do |req|
      #   req.headers['Authorization'] = "Bearer #{ENV['CLICKSIGN_API_KEY']}"
      #   req.body = { document: { path: @document_path, signers: @signers } }.to_json
      # end

      Rails.logger.info "[Clicksign] Solicitação de assinatura criada para #{@document_path}"
      { status: 'pending', document: @document_path, signers: @signers }
    end
  end
end