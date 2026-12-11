# typed: strong

module FinchAPI
  module Resources
    class Sandbox
      class Connections
        class Accounts
          # Create a new account for an existing connection (company/provider pair)
          sig do
            params(
              company_id: String,
              provider_id: String,
              authentication_type:
                FinchAPI::Sandbox::Connections::AccountCreateParams::AuthenticationType::OrSymbol,
              products: T::Array[String],
              request_options: FinchAPI::RequestOptions::OrHash
            ).returns(
              FinchAPI::Models::Sandbox::Connections::AccountCreateResponse
            )
          end
          def create(
            company_id:,
            # The provider associated with the `access_token`
            provider_id:,
            authentication_type: nil,
            # Optional, defaults to Organization products (`company`, `directory`,
            # `employment`, `individual`)
            products: nil,
            request_options: {}
          )
          end

          # Update an existing sandbox account. Change the connection status to understand
          # how the Finch API responds.
          sig do
            params(
              entity_ids: T::Array[String],
              connection_status: FinchAPI::ConnectionStatusType::OrSymbol,
              request_options: FinchAPI::RequestOptions::OrHash
            ).returns(
              FinchAPI::Models::Sandbox::Connections::AccountUpdateResponse
            )
          end
          def update(
            # Query param: The entity IDs to specify which entities' data to access. Provide
            # exactly one entity ID per request; a maximum of one is accepted. Required when
            # the connection has more than one entity — omitting it returns a `400`
            # `invalid_request_error`. Optional for single-entity connections.
            entity_ids: nil,
            # Body param
            connection_status: nil,
            request_options: {}
          )
          end

          # @api private
          sig { params(client: FinchAPI::Client).returns(T.attached_class) }
          def self.new(client:)
          end
        end
      end
    end
  end
end
