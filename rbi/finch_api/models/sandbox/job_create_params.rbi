# typed: strong

module FinchAPI
  module Models
    module Sandbox
      class JobCreateParams < FinchAPI::Internal::Type::BaseModel
        extend FinchAPI::Internal::Type::RequestParameters::Converter
        include FinchAPI::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              FinchAPI::Sandbox::JobCreateParams,
              FinchAPI::Internal::AnyHash
            )
          end

        # The type of job to start. Currently the only supported type is `data_sync_all`
        sig { returns(FinchAPI::Sandbox::JobCreateParams::Type::OrSymbol) }
        attr_accessor :type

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
            type: FinchAPI::Sandbox::JobCreateParams::Type::OrSymbol,
            entity_ids: T::Array[String],
            request_options: FinchAPI::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # The type of job to start. Currently the only supported type is `data_sync_all`
          type:,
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
              type: FinchAPI::Sandbox::JobCreateParams::Type::OrSymbol,
              entity_ids: T::Array[String],
              request_options: FinchAPI::RequestOptions
            }
          )
        end
        def to_hash
        end

        # The type of job to start. Currently the only supported type is `data_sync_all`
        module Type
          extend FinchAPI::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, FinchAPI::Sandbox::JobCreateParams::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          DATA_SYNC_ALL =
            T.let(
              :data_sync_all,
              FinchAPI::Sandbox::JobCreateParams::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[FinchAPI::Sandbox::JobCreateParams::Type::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
