# frozen_string_literal: true

module FinchAPI
  module Resources
    class Sandbox
      class Directory
        # Some parameter documentations has been truncated, see
        # {FinchAPI::Models::Sandbox::DirectoryCreateParams} for more details.
        #
        # Add new individuals to a sandbox company
        #
        # @overload create(entity_ids: nil, body: nil, request_options: {})
        #
        # @param entity_ids [Array<String>] Query param: The entity IDs to specify which entities' data to access. Provide e
        #
        # @param body [Array<FinchAPI::Models::Sandbox::DirectoryCreateParams::Body>] Body param: Array of individuals to create. Takes all combined fields from `/ind
        #
        # @param request_options [FinchAPI::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Array<Object>]
        #
        # @see FinchAPI::Models::Sandbox::DirectoryCreateParams
        def create(params = {})
          parsed, options = FinchAPI::Sandbox::DirectoryCreateParams.dump_request(params)
          query = FinchAPI::Internal::Util.encode_query_params(parsed.except(:body))
          @client.request(
            method: :post,
            path: "sandbox/directory",
            query: query,
            body: parsed[:body],
            model: FinchAPI::Internal::Type::ArrayOf[FinchAPI::Internal::Type::Unknown],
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
