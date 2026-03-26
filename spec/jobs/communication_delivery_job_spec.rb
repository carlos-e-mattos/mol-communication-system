require 'rails_helper'

RSpec.describe CommunicationDeliveryJob, type: :job do
  let(:client) { Client.create!(name: "Carlos", email: "carlos@example.com", phone: "11999999999") }
  let(:communication) { Communication.create!(client: client, communication_type: :email, content: "Olá", status: :pending) }

  it "instancia o DeliveryService e chama o método call" do
    service_double = instance_double(Communications::DeliveryService)
    
    expect(Communications::DeliveryService).to receive(:new).with(communication).and_return(service_double)
    expect(service_double).to receive(:call)

    described_class.perform_now(communication.id)
  end

  it "enfileira o job corretamente" do
    expect {
      CommunicationDeliveryJob.perform_later(communication.id)
    }.to have_enqueued_job(CommunicationDeliveryJob)
  end
end