# typed: strong

module FinchAPI
  module Resources
    class Sandbox
      class Jobs
        class Configuration
          # Get configurations for sandbox jobs
          sig do
            params(
              entity_ids: T::Array[String],
              request_options: FinchAPI::RequestOptions::OrHash
            ).returns(
              T::Array[FinchAPI::Sandbox::Jobs::SandboxJobConfiguration]
            )
          end
          def retrieve(
            # The entity IDs to specify which entities' data to access. Provide exactly one
            # entity ID per request; a maximum of one is accepted. Required when the
            # connection has more than one entity — omitting it returns a `400`
            # `invalid_request_error`. Optional for single-entity connections.
            entity_ids: nil,
            request_options: {}
          )
          end

          # Update configurations for sandbox jobs
          sig do
            params(
              completion_status:
                FinchAPI::Sandbox::Jobs::SandboxJobConfiguration::CompletionStatus::OrSymbol,
              type:
                FinchAPI::Sandbox::Jobs::SandboxJobConfiguration::Type::OrSymbol,
              entity_ids: T::Array[String],
              request_options: FinchAPI::RequestOptions::OrHash
            ).returns(FinchAPI::Sandbox::Jobs::SandboxJobConfiguration)
          end
          def update(
            # Body param
            completion_status:,
            # Body param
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
end
