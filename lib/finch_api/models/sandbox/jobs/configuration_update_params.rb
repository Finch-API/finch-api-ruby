# frozen_string_literal: true

module FinchAPI
  module Models
    module Sandbox
      module Jobs
        # @see FinchAPI::Resources::Sandbox::Jobs::Configuration#update
        class ConfigurationUpdateParams < FinchAPI::Models::Sandbox::Jobs::SandboxJobConfiguration
          extend FinchAPI::Internal::Type::RequestParameters::Converter
          include FinchAPI::Internal::Type::RequestParameters

          # @!attribute entity_ids
          #   The entity IDs to specify which entities' data to access. Provide exactly one
          #   entity ID per request; a maximum of one is accepted. Required when the
          #   connection has more than one entity — omitting it returns a `400`
          #   `invalid_request_error`. Optional for single-entity connections.
          #
          #   @return [Array<String>, nil]
          optional :entity_ids, FinchAPI::Internal::Type::ArrayOf[String]

          # @!method initialize(entity_ids: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {FinchAPI::Models::Sandbox::Jobs::ConfigurationUpdateParams} for more details.
          #
          #   @param entity_ids [Array<String>] The entity IDs to specify which entities' data to access. Provide exactly one en
          #
          #   @param request_options [FinchAPI::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
