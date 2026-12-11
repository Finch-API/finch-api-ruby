# frozen_string_literal: true

module FinchAPI
  module Resources
    class Sandbox
      class Company
        # Some parameter documentations has been truncated, see
        # {FinchAPI::Models::Sandbox::CompanyUpdateParams} for more details.
        #
        # Update a sandbox company's data
        #
        # @overload update(accounts:, departments:, ein:, entity:, legal_name:, locations:, primary_email:, primary_phone_number:, entity_ids: nil, request_options: {})
        #
        # @param accounts [Array<FinchAPI::Models::Sandbox::CompanyUpdateParams::Account>, nil] Body param: An array of bank account objects associated with the payroll/HRIS sy
        #
        # @param departments [Array<FinchAPI::Models::Sandbox::CompanyUpdateParams::Department, nil>, nil] Body param: The array of company departments.
        #
        # @param ein [String, nil] Body param: The employer identification number.
        #
        # @param entity [FinchAPI::Models::Sandbox::CompanyUpdateParams::Entity, nil] Body param: The entity type object.
        #
        # @param legal_name [String, nil] Body param: The legal name of the company.
        #
        # @param locations [Array<FinchAPI::Models::Location, nil>, nil] Body param
        #
        # @param primary_email [String, nil] Body param: The email of the main administrator on the account.
        #
        # @param primary_phone_number [String, nil] Body param: The phone number of the main administrator on the account. Format: E
        #
        # @param entity_ids [Array<String>] Query param: The entity IDs to specify which entities' data to access. Provide e
        #
        # @param request_options [FinchAPI::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [FinchAPI::Models::Sandbox::CompanyUpdateResponse]
        #
        # @see FinchAPI::Models::Sandbox::CompanyUpdateParams
        def update(params)
          query_params = [:entity_ids]
          parsed, options = FinchAPI::Sandbox::CompanyUpdateParams.dump_request(params)
          query = FinchAPI::Internal::Util.encode_query_params(parsed.slice(*query_params))
          @client.request(
            method: :put,
            path: "sandbox/company",
            query: query,
            body: parsed.except(*query_params),
            model: FinchAPI::Models::Sandbox::CompanyUpdateResponse,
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
