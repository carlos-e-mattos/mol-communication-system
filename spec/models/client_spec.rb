require 'rails_helper'

RSpec.describe Client, type: :model do
  it 'é válido com atributos corretos' do
    expect(Client.new(name: 'João', email: 'joao@mol.com')).to be_valid
  end

  it 'é inválido sem nome' do
    expect(Client.new(email: 'joao@mol.com')).not_to be_valid
  end

  it 'é inválido sem email' do
    expect(Client.new(name: 'João')).not_to be_valid
  end

  it 'não permite email duplicado' do
    Client.create!(name: 'João', email: 'joao@mol.com')
    expect(Client.new(name: 'João 2', email: 'joao@mol.com')).not_to be_valid
  end
end