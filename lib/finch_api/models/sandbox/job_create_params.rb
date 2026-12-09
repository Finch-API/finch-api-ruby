# frozen_string_literal: true

module FinchAPI
  module Models
    module Sandbox
      # @see FinchAPI::Resources::Sandbox::Jobs#create
      class JobCreateParams < FinchAPI::Internal::Type::BaseModel
        extend FinchAPI::Internal::Type::RequestParameters::Converter
        include FinchAPI::Internal::Type::RequestParameters

        # @!attribute type
        #   The type of job to start. Currently the only supported type is `data_sync_all`
        #
        #   @return [Symbol, FinchAPI::Models::Sandbox::JobCreateParams::Type]
        required :type, enum: -> { FinchAPI::Sandbox::JobCreateParams::Type }

        # @!attribute entity_ids
        #   The entity IDs to specify which entities' data to access. Provide exactly one
        #   entity ID per request; a maximum of one is accepted. Required when the
        #   connection has more than one entity — omitting it returns a `400`
        #   `invalid_request_error`. Optional for single-entity connections.
        #
        #   @return [Array<String>, nil]
        optional :entity_ids, FinchAPI::Internal::Type::ArrayOf[String]

        # @!method initialize(type:, entity_ids: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {FinchAPI::Models::Sandbox::JobCreateParams} for more details.
        #
        #   @param type [Symbol, FinchAPI::Models::Sandbox::JobCreateParams::Type] The type of job to start. Currently the only supported type is `data_sync_all`
        #
        #   @param entity_ids [Array<String>] The entity IDs to specify which entities' data to access. Provide exactly one en
        #
        #   @param request_options [FinchAPI::RequestOptions, Hash{Symbol=>Object}]

        # The type of job to start. Currently the only supported type is `data_sync_all`
        module Type
          extend FinchAPI::Internal::Type::Enum

          DATA_SYNC_ALL = :data_sync_all

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
