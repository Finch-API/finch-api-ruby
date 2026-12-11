# typed: strong

module FinchAPI
  module Resources
    class Sandbox
      class Jobs
        sig { returns(FinchAPI::Resources::Sandbox::Jobs::Configuration) }
        attr_reader :configuration

        # Enqueue a new sandbox job
        sig do
          params(
            type: FinchAPI::Sandbox::JobCreateParams::Type::OrSymbol,
            entity_ids: T::Array[String],
            request_options: FinchAPI::RequestOptions::OrHash
          ).returns(FinchAPI::Models::Sandbox::JobCreateResponse)
        end
        def create(
          # Body param: The type of job to start. Currently the only supported type is
          # `data_sync_all`
          type:,
          # Query param: The entity IDs to specify which entities' data to access. Provide
          # exactly one entity ID per request; a maximum of one is accepted. Required when
          # the connection has more than one entity — omitting it returns a `400`
          # `invalid_request_error`. Optional for single-entity connections.
          entity_ids: nil,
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
