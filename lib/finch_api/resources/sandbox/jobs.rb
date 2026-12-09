# frozen_string_literal: true

module FinchAPI
  module Resources
    class Sandbox
      class Jobs
        # @return [FinchAPI::Resources::Sandbox::Jobs::Configuration]
        attr_reader :configuration

        # Some parameter documentations has been truncated, see
        # {FinchAPI::Models::Sandbox::JobCreateParams} for more details.
        #
        # Enqueue a new sandbox job
        #
        # @overload create(type:, entity_ids: nil, request_options: {})
        #
        # @param type [Symbol, FinchAPI::Models::Sandbox::JobCreateParams::Type] Body param: The type of job to start. Currently the only supported type is `data
        #
        # @param entity_ids [Array<String>] Query param: The entity IDs to specify which entities' data to access. Provide e
        #
        # @param request_options [FinchAPI::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [FinchAPI::Models::Sandbox::JobCreateResponse]
        #
        # @see FinchAPI::Models::Sandbox::JobCreateParams
        def create(params)
          query_params = [:entity_ids]
          parsed, options = FinchAPI::Sandbox::JobCreateParams.dump_request(params)
          query = FinchAPI::Internal::Util.encode_query_params(parsed.slice(*query_params))
          @client.request(
            method: :post,
            path: "sandbox/jobs",
            query: query,
            body: parsed.except(*query_params),
            model: FinchAPI::Models::Sandbox::JobCreateResponse,
            security: {bearer_auth: true},
            options: options
          )
        end

        # @api private
        #
        # @param client [FinchAPI::Client]
        def initialize(client:)
          @client = client
          @configuration = FinchAPI::Resources::Sandbox::Jobs::Configuration.new(client: client)
        end
      end
    end
  end
end
