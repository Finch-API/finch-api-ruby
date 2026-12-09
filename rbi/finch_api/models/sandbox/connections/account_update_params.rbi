# typed: strong

module FinchAPI
  module Models
    module Sandbox
      module Connections
        class AccountUpdateParams < FinchAPI::Internal::Type::BaseModel
          extend FinchAPI::Internal::Type::RequestParameters::Converter
          include FinchAPI::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                FinchAPI::Sandbox::Connections::AccountUpdateParams,
                FinchAPI::Internal::AnyHash
              )
            end

          # The entity IDs to specify which entities' data to access. Provide exactly one
          # entity ID per request; a maximum of one is accepted. Required when the
          # connection has more than one entity — omitting it returns a `400`
          # `invalid_request_error`. Optional for single-entity connections.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :entity_ids

          sig { params(entity_ids: T::Array[String]).void }
          attr_writer :entity_ids

          sig { returns(T.nilable(FinchAPI::ConnectionStatusType::OrSymbol)) }
          attr_reader :connection_status

          sig do
            params(
              connection_status: FinchAPI::ConnectionStatusType::OrSymbol
            ).void
          end
          attr_writer :connection_status

          sig do
            params(
              entity_ids: T::Array[String],
              connection_status: FinchAPI::ConnectionStatusType::OrSymbol,
              request_options: FinchAPI::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # The entity IDs to specify which entities' data to access. Provide exactly one
            # entity ID per request; a maximum of one is accepted. Required when the
            # connection has more than one entity — omitting it returns a `400`
            # `invalid_request_error`. Optional for single-entity connections.
            entity_ids: nil,
            connection_status: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                entity_ids: T::Array[String],
                connection_status: FinchAPI::ConnectionStatusType::OrSymbol,
                request_options: FinchAPI::RequestOptions
              }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
