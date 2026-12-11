# frozen_string_literal: true

module FinchAPI
  module Resources
    class Sandbox
      class Jobs
        class Configuration
          # Some parameter documentations has been truncated, see
          # {FinchAPI::Models::Sandbox::Jobs::ConfigurationRetrieveParams} for more details.
          #
          # Get configurations for sandbox jobs
          #
          # @overload retrieve(entity_ids: nil, request_options: {})
          #
          # @param entity_ids [Array<String>] The entity IDs to specify which entities' data to access. Provide exactly one en
          #
          # @param request_options [FinchAPI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Array<FinchAPI::Models::Sandbox::Jobs::SandboxJobConfiguration>]
          #
          # @see FinchAPI::Models::Sandbox::Jobs::ConfigurationRetrieveParams
          def retrieve(params = {})
            parsed, options = FinchAPI::Sandbox::Jobs::ConfigurationRetrieveParams.dump_request(params)
            query = FinchAPI::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: "sandbox/jobs/configuration",
              query: query,
              model: FinchAPI::Internal::Type::ArrayOf[FinchAPI::Sandbox::Jobs::SandboxJobConfiguration],
              security: {bearer_auth: true},
              options: options
            )
          end

          # Some parameter documentations has been truncated, see
          # {FinchAPI::Models::Sandbox::Jobs::ConfigurationUpdateParams} for more details.
          #
          # Update configurations for sandbox jobs
          #
          # @overload update(completion_status:, type:, entity_ids: nil, request_options: {})
          #
          # @param completion_status [Symbol, FinchAPI::Models::Sandbox::Jobs::SandboxJobConfiguration::CompletionStatus] Body param
          #
          # @param type [Symbol, FinchAPI::Models::Sandbox::Jobs::SandboxJobConfiguration::Type] Body param
          #
          # @param entity_ids [Array<String>] Query param: The entity IDs to specify which entities' data to access. Provide e
          #
          # @param request_options [FinchAPI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [FinchAPI::Models::Sandbox::Jobs::SandboxJobConfiguration]
          #
          # @see FinchAPI::Models::Sandbox::Jobs::ConfigurationUpdateParams
          def update(params)
            query_params = [:entity_ids]
            parsed, options = FinchAPI::Sandbox::Jobs::ConfigurationUpdateParams.dump_request(params)
            query = FinchAPI::Internal::Util.encode_query_params(parsed.slice(*query_params))
            @client.request(
              method: :put,
              path: "sandbox/jobs/configuration",
              query: query,
              body: parsed.except(*query_params),
              model: FinchAPI::Sandbox::Jobs::SandboxJobConfiguration,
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
