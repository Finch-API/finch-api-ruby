# frozen_string_literal: true

module FinchAPI
  module Resources
    class Sandbox
      class Connections
        class Accounts
          # Some parameter documentations has been truncated, see
          # {FinchAPI::Models::Sandbox::Connections::AccountCreateParams} for more details.
          #
          # Create a new account for an existing connection (company/provider pair)
          #
          # @overload create(company_id:, provider_id:, authentication_type: nil, products: nil, request_options: {})
          #
          # @param company_id [String]
          #
          # @param provider_id [String] The provider associated with the `access_token`
          #
          # @param authentication_type [Symbol, FinchAPI::Models::Sandbox::Connections::AccountCreateParams::AuthenticationType]
          #
          # @param products [Array<String>] Optional, defaults to Organization products (`company`, `directory`, `employment
          #
          # @param request_options [FinchAPI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [FinchAPI::Models::Sandbox::Connections::AccountCreateResponse]
          #
          # @see FinchAPI::Models::Sandbox::Connections::AccountCreateParams
          def create(params)
            parsed, options = FinchAPI::Sandbox::Connections::AccountCreateParams.dump_request(params)
            @client.request(
              method: :post,
              path: "sandbox/connections/accounts",
              body: parsed,
              model: FinchAPI::Models::Sandbox::Connections::AccountCreateResponse,
              security: {basic_auth: true},
              options: options
            )
          end

          # Some parameter documentations has been truncated, see
          # {FinchAPI::Models::Sandbox::Connections::AccountUpdateParams} for more details.
          #
          # Update an existing sandbox account. Change the connection status to understand
          # how the Finch API responds.
          #
          # @overload update(entity_ids: nil, connection_status: nil, request_options: {})
          #
          # @param entity_ids [Array<String>] Query param: The entity IDs to specify which entities' data to access. Provide e
          #
          # @param connection_status [Symbol, FinchAPI::Models::ConnectionStatusType] Body param
          #
          # @param request_options [FinchAPI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [FinchAPI::Models::Sandbox::Connections::AccountUpdateResponse]
          #
          # @see FinchAPI::Models::Sandbox::Connections::AccountUpdateParams
          def update(params = {})
            query_params = [:entity_ids]
            parsed, options = FinchAPI::Sandbox::Connections::AccountUpdateParams.dump_request(params)
            query = FinchAPI::Internal::Util.encode_query_params(parsed.slice(*query_params))
            @client.request(
              method: :put,
              path: "sandbox/connections/accounts",
              query: query,
              body: parsed.except(*query_params),
              model: FinchAPI::Models::Sandbox::Connections::AccountUpdateResponse,
              security: {bearer_auth: true},
              options: options
            )
          end

          # @api private
          #
          # @param client [FinchAPI::Client]
          def initialize(client:)
            @client = client
          end
        end
      end
    end
  end
end
