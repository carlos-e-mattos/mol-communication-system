class CommunicationDeliveryJob < ApplicationJob
  queue_as :default

  retry_on StandardError, wait: :exponentially_longer, attempts: 3

  def perform(communication_id)
    communication = Communication.find(communication_id)
    Communications::DeliveryService.new(communication).call
  end
end