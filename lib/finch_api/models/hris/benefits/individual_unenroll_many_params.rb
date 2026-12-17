# frozen_string_literal: true

module FinchAPI
  module Models
    module HRIS
      module Benefits
        # @see FinchAPI::Resources::HRIS::Benefits::Individuals#unenroll_many
        class IndividualUnenrollManyParams < FinchAPI::Internal::Type::BaseModel
          extend FinchAPI::Internal::Type::RequestParameters::Converter
          include FinchAPI::Internal::Type::RequestParameters

          # @!attribute benefit_id
          #
          #   @return [String]
          required :benefit_id, String

          # @!attribute entity_ids
          #   The entity IDs to specify which entities' data to access. Provide exactly one
          #   entity ID per request; a maximum of one is accepted. Required when the
          #   connection has more than one entity — omitting it returns a `400`
          #   `invalid_request_error`. Optional for single-entity connections.
          #
          #   @return [Array<String>, nil]
          optional :entity_ids, FinchAPI::Internal::Type::ArrayOf[String]

          # @!attribute individual_ids
          #   Array of individual_ids to unenroll. Each unenroll takes effect right away.
          #
          #   @return [Array<String>, nil]
          optional :individual_ids, FinchAPI::Internal::Type::ArrayOf[String]

          # @!attribute individuals
          #   Array of individuals to unenroll, each with an optional effective date. Sending
          #   the same `individual_id` twice with different dates returns 400.
          #
          #   @return [Array<FinchAPI::Models::HRIS::Benefits::IndividualUnenrollManyParams::Individual>, nil]
          optional :individuals,
                   -> { FinchAPI::Internal::Type::ArrayOf[FinchAPI::HRIS::Benefits::IndividualUnenrollManyParams::Individual] }

          # @!method initialize(benefit_id:, entity_ids: nil, individual_ids: nil, individuals: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {FinchAPI::Models::HRIS::Benefits::IndividualUnenrollManyParams} for more
          #   details.
          #
          #   @param benefit_id [String]
          #
          #   @param entity_ids [Array<String>] The entity IDs to specify which entities' data to access. Provide exactly one en
          #
          #   @param individual_ids [Array<String>] Array of individual_ids to unenroll. Each unenroll takes effect right away.
          #
          #   @param individuals [Array<FinchAPI::Models::HRIS::Benefits::IndividualUnenrollManyParams::Individual>] Array of individuals to unenroll, each with an optional effective date. Sending
          #
          #   @param request_options [FinchAPI::RequestOptions, Hash{Symbol=>Object}]

          class Individual < FinchAPI::Internal::Type::BaseModel
            # @!attribute individual_id
            #   Finch id of the individual to unenroll
            #
            #   @return [String]
            required :individual_id, String

            # @!attribute effective_date
            #   The date the unenrollment will take effect. Missing, null, today or a past date
            #   unenrolls right away. On automated integrations, when every individual in the
            #   request shares one future date, the unenrollment is held until 00:00 UTC on that
            #   date. When a request mixes due-now and future dates, or uses different future
            #   dates, the future-dated individuals are unenrolled manually, as on assisted
            #   integrations; sandbox integrations return 400 instead. On assisted integrations,
            #   a future-dated unenrollment is worked right away, with the date entered as the
            #   stop date where the provider supports one, otherwise on that date. Automated
            #   integrations that process requests synchronously return 400 for a future date.
            #
            #   @return [Date, nil]
            optional :effective_date, Date, nil?: true

            # @!method initialize(individual_id:, effective_date: nil)
            #   Some parameter documentations has been truncated, see
            #   {FinchAPI::Models::HRIS::Benefits::IndividualUnenrollManyParams::Individual} for
            #   more details.
            #
            #   @param individual_id [String] Finch id of the individual to unenroll
            #
            #   @param effective_date [Date, nil] The date the unenrollment will take effect. Missing, null, today or a past date
          end
        end
      end
    end
  end
end
