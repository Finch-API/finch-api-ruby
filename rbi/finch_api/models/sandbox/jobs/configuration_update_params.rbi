# typed: strong

module FinchAPI
  module Models
    module Sandbox
      module Jobs
        class ConfigurationUpdateParams < FinchAPI::Models::Sandbox::Jobs::SandboxJobConfiguration
          extend FinchAPI::Internal::Type::RequestParameters::Converter
          include FinchAPI::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                FinchAPI::Sandbox::Jobs::ConfigurationUpdateParams,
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

          sig do
            params(
              entity_ids: T::Array[String],
              request_options: FinchAPI::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # The entity IDs to specify which entities' data to access. Provide exactly one
            # entity ID per request; a maximum of one is accepted. Required when the
            # connection has more than one entity — omitting it returns a `400`
            # `invalid_request_error`. Optional for single-entity connections.
            entity_ids: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                entity_ids: T::Array[String],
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
