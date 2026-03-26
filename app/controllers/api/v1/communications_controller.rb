module Api
  module V1
    class CommunicationsController < BaseController
      before_action :set_communication, only: %i[show update destroy]

      def index
        @communications = Communication.includes(:client).order(created_at: :desc)
        render json: @communications.as_json(include: { client: { only: %i[id name email] } })
      end

      def show
        render json: @communication.as_json(include: { client: { only: %i[id name email] } })
      end

      def create
        @communication = Communication.new(communication_params)
        @communication.status = :pending

        if @communication.save
          CommunicationDeliveryJob.perform_later(@communication.id)
          render json: @communication, status: :created
        else
          render json: { errors: @communication.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def update
        if @communication.update(communication_params)
          render json: @communication
        else
          render json: { errors: @communication.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def destroy
        @communication.destroy
        head :no_content
      end

      private

      def set_communication
        @communication = Communication.find(params[:id])
      end

      def communication_params
        params.require(:communication).permit(:client_id, :communication_type, :content)
      end
    end
  end
end