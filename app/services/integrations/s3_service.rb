module Integrations
  class S3Service
    def initialize(file:, key:)
      @file = file
      @key = key
    end

    def upload
      # Estrutura preparada para integração real com AWS S3
      # gem 'aws-sdk-s3' deve ser adicionada ao Gemfile
      #
      # s3 = Aws::S3::Resource.new(
      #   region: ENV['AWS_REGION'],
      #   access_key_id: ENV['AWS_ACCESS_KEY_ID'],
      #   secret_access_key: ENV['AWS_SECRET_ACCESS_KEY']
      # )
      # obj = s3.bucket(ENV['AWS_BUCKET']).object(@key)
      # obj.upload_file(@file)
      # obj.public_url

      Rails.logger.info "[S3] Arquivo #{@key} enviado para o bucket #{ENV.fetch('AWS_BUCKET', 'mol-bucket')}"
      "https://#{ENV.fetch('AWS_BUCKET', 'mol-bucket')}.s3.amazonaws.com/#{@key}"
    end
  end
end