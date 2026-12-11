# frozen_string_literal: true

module FinchAPI
  module Resources
    class Sandbox
      class Individual
        # Some parameter documentations has been truncated, see
        # {FinchAPI::Models::Sandbox::IndividualUpdateParams} for more details.
        #
        # Update sandbox individual
        #
        # @overload update(individual_id, entity_ids: nil, dob: nil, emails: nil, encrypted_ssn: nil, ethnicity: nil, first_name: nil, gender: nil, last_name: nil, marital_status: nil, middle_name: nil, phone_numbers: nil, preferred_name: nil, residence: nil, ssn: nil, request_options: {})
        #
        # @param individual_id [String] Path param
        #
        # @param entity_ids [Array<String>] Query param: The entity IDs to specify which entities' data to access. Provide e
        #
        # @param dob [String, nil] Body param
        #
        # @param emails [Array<FinchAPI::Models::Sandbox::IndividualUpdateParams::Email>, nil] Body param
        #
        # @param encrypted_ssn [String, nil] Body param: Social Security Number of the individual in **encrypted** format. Th
        #
        # @param ethnicity [Symbol, FinchAPI::Models::Sandbox::IndividualUpdateParams::Ethnicity, nil] Body param: The EEOC-defined ethnicity of the individual.
        #
        # @param first_name [String, nil] Body param: The legal first name of the individual.
        #
        # @param gender [Symbol, FinchAPI::Models::Sandbox::IndividualUpdateParams::Gender, nil] Body param: The gender of the individual.
        #
        # @param last_name [String, nil] Body param: The legal last name of the individual.
        #
        # @param marital_status [Symbol, FinchAPI::Models::Sandbox::IndividualUpdateParams::MaritalStatus, nil] Body param: The employee's marital status, used for beneficiary designation and
        #
        # @param middle_name [String, nil] Body param: The legal middle name of the individual.
        #
        # @param phone_numbers [Array<FinchAPI::Models::Sandbox::IndividualUpdateParams::PhoneNumber, nil>, nil] Body param
        #
        # @param preferred_name [String, nil] Body param: The preferred name of the individual.
        #
        # @param residence [FinchAPI::Models::Location, nil] Body param
        #
        # @param ssn [String, nil] Body param: Social Security Number of the individual. This field is only availab
        #
        # @param request_options [FinchAPI::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [FinchAPI::Models::Sandbox::IndividualUpdateResponse]
        #
        # @see FinchAPI::Models::Sandbox::IndividualUpdateParams
        def update(individual_id, params = {})
          query_params = [:entity_ids]
          parsed, options = FinchAPI::Sandbox::IndividualUpdateParams.dump_request(params)
          query = FinchAPI::Internal::Util.encode_query_params(parsed.slice(*query_params))
          @client.request(
            method: :put,
            path: ["sandbox/individual/%1$s", individual_id],
            query: query,
            body: parsed.except(*query_params),
            model: FinchAPI::Models::Sandbox::IndividualUpdateResponse,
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
