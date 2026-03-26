require 'rails_helper'

RSpec.describe Communications::DeliveryService do
  let(:client) { Client.create!(name: "Carlos", email: "carlos@example.com", phone: "11999999999") }
  let(:communication) { Communication.create!(client: client, communication_type: :email, content: "Teste", status: :pending) }
  subject { described_class.new(communication) }

  context "quando o envio tem sucesso" do
    it "muda o status para enviado" do
      subject.call
      expect(communication.reload.status).to eq('sent')
    end
  end

  context "quando ocorre um erro no envio" do
    before do
      allow_any_instance_of(Communications::DeliveryService)
        .to receive(:send_via_sendgrid)
        .and_raise(StandardError, "Erro de Conexão")
    end

    it "muda o status para falha" do
      subject.call
      expect(communication.reload.status).to eq('failure')
    end
  end
end