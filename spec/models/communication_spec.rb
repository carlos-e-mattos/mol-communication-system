require 'rails_helper'

RSpec.describe Communication, type: :model do
  let(:client) { Client.create!(name: 'Carlos', email: 'carlos@mol.com', phone: '11999999999') }

  it 'é válido com atributos corretos' do
    c = Communication.new(client: client, communication_type: :email, content: 'Olá', status: :pending)
    expect(c).to be_valid
  end

  it 'é inválido sem content' do
    c = Communication.new(client: client, communication_type: :email)
    expect(c).not_to be_valid
  end

  it 'é inválido sem communication_type' do
    c = Communication.new(client: client, content: 'Olá')
    expect(c).not_to be_valid
  end

  it 'pertence a um cliente' do
    c = Communication.create!(client: client, communication_type: :sms, content: 'Teste', status: :pending)
    expect(c.client).to eq(client)
  end
end