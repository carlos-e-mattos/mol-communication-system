module Integrations
  class OauthService
    # Estrutura preparada para autenticação via OAuth/SAML
    # Para OAuth: gem 'omniauth' + provider específico (omniauth-google-oauth2, omniauth-github)
    # Para SAML: gem 'omniauth-saml'
    #
    # Configuração em config/initializers/omniauth.rb:
    #
    # Rails.application.config.middleware.use OmniAuth::Builder do
    #   provider :google_oauth2,
    #     ENV['GOOGLE_CLIENT_ID'],
    #     ENV['GOOGLE_CLIENT_SECRET']
    #
    #   provider :saml,
    #     idp_sso_target_url: ENV['SAML_IDP_SSO_URL'],
    #     idp_cert: ENV['SAML_IDP_CERT'],
    #     assertion_consumer_service_url: ENV['SAML_CALLBACK_URL']
    # end

    def self.callback_url(provider)
      "/auth/#{provider}/callback"
    end
  end
end