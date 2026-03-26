
## Instalação com Docker
```bash
git clone git@github.com:carlos-e-mattos/mol-communication-system.git
cd mol-communication-system
docker-compose up --build
```

Em outro terminal:
```bash
docker-compose exec web rails db:create db:migrate
```

## Criando usuário
```bash
docker-compose exec web rails console
User.create!(email: 'admin@mol.com', password: 'password123')
```

## URLs principais

| URL | Descrição |
|-----|-----------|
| `http://localhost:3000` | Front-end AngularJS |
| `POST /api/v1/auth/register` | Cadastro de usuário |
| `POST /api/v1/auth/login` | Login — retorna JWT no header `Authorization` |
| `DELETE /api/v1/auth/logout` | Logout |
| `GET /api/v1/clients` | Listagem de clientes |
| `POST /api/v1/clients` | Criar cliente |
| `PUT /api/v1/clients/:id` | Editar cliente |
| `DELETE /api/v1/clients/:id` | Excluir cliente |
| `GET /api/v1/communications` | Listagem de comunicações |
| `POST /api/v1/communications` | Criar comunicação |
| `PUT /api/v1/communications/:id` | Editar comunicação |
| `DELETE /api/v1/communications/:id` | Excluir comunicação |

## Autenticação

Todos os endpoints da API exigem JWT. Faça login e use o token retornado no header:
```
Authorization: Bearer <token>
```

## Testes
```bash
docker-compose exec web bundle exec rspec
```

## Integrações externas

Estrutura preparada em `app/services/integrations/`:

| Serviço | Arquivo | Variável de ambiente |
|---------|---------|----------------------|
| SendGrid | `sendgrid_service.rb` | `SENDGRID_API_KEY` |
| Twilio | `twilio_service.rb` | `TWILIO_ACCOUNT_SID`, `TWILIO_AUTH_TOKEN` |
| AWS S3 | `s3_service.rb` | `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `AWS_BUCKET` |
| Clicksign | `clicksign_service.rb` | `CLICKSIGN_API_KEY` |
| OAuth/SAML | `oauth_service.rb` | `GOOGLE_CLIENT_ID`, `SAML_IDP_SSO_URL` |

## Arquitetura
```
app/
  controllers/api/v1/   # endpoints REST
  services/
    communications/     # DeliveryService — orquestra o envio
    integrations/       # adaptadores para serviços externos
  jobs/                 # CommunicationDeliveryJob — processamento assíncrono
public/frontend/        # SPA AngularJS
```