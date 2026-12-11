# typed: strong

module FinchAPI
  module Resources
    class Sandbox
      class Directory
        # Add new individuals to a sandbox company
        sig do
          params(
            entity_ids: T::Array[String],
            body:
              T::Array[FinchAPI::Sandbox::DirectoryCreateParams::Body::OrHash],
            request_options: FinchAPI::RequestOptions::OrHash
          ).returns(T::Array[T.anything])
        end
        def create(
          # Query param: The entity IDs to specify which entities' data to access. Provide
          # exactly one entity ID per request; a maximum of one is accepted. Required when
          # the connection has more than one entity — omitting it returns a `400`
          # `invalid_request_error`. Optional for single-entity connections.
          entity_ids: nil,
          # Body param: Array of individuals to create. Takes all combined fields from
          # `/individual` and `/employment` endpoints. All fields are optional.
          body: nil,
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
