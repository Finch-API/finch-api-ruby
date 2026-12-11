# frozen_string_literal: true

module FinchAPI
  module Resources
    class Sandbox
      class Employment
        # Some parameter documentations has been truncated, see
        # {FinchAPI::Models::Sandbox::EmploymentUpdateParams} for more details.
        #
        # Update sandbox employment
        #
        # @overload update(individual_id, entity_ids: nil, benefit_eligibility_class: nil, class_code: nil, custom_fields: nil, department: nil, employment: nil, employment_status: nil, end_date: nil, first_name: nil, flsa_status: nil, highly_compensated_employee: nil, income: nil, income_history: nil, is_active: nil, key_employee: nil, last_name: nil, latest_rehire_date: nil, location: nil, manager: nil, middle_name: nil, source_id: nil, start_date: nil, title: nil, union_code: nil, union_local: nil, request_options: {})
        #
        # @param individual_id [String] Path param
        #
        # @param entity_ids [Array<String>] Query param: The entity IDs to specify which entities' data to access. Provide e
        #
        # @param benefit_eligibility_class [String, nil] Body param: The employer defined benefit eligibility class that groups an employ
        #
        # @param class_code [String, nil] Body param: Worker's compensation classification code for this employee
        #
        # @param custom_fields [Array<FinchAPI::Models::Sandbox::EmploymentUpdateParams::CustomField>, nil] Body param: Custom fields for the individual. These are fields which are defined
        #
        # @param department [FinchAPI::Models::Sandbox::EmploymentUpdateParams::Department, nil] Body param: The department object.
        #
        # @param employment [FinchAPI::Models::Sandbox::EmploymentUpdateParams::Employment, nil] Body param: The employment object.
        #
        # @param employment_status [Symbol, FinchAPI::Models::Sandbox::EmploymentUpdateParams::EmploymentStatus, nil] Body param: The detailed employment status of the individual.
        #
        # @param end_date [String, nil] Body param
        #
        # @param first_name [String, nil] Body param: The legal first name of the individual.
        #
        # @param flsa_status [Symbol, FinchAPI::Models::Sandbox::EmploymentUpdateParams::FlsaStatus, nil] Body param: The FLSA status of the individual. Available options: `exempt`, `non
        #
        # @param highly_compensated_employee [Boolean, nil] Body param: IRS flag indicating whether the employee is classified as a Highly C
        #
        # @param income [FinchAPI::Models::Income, nil] Body param: The employee's income as reported by the provider. This may not alwa
        #
        # @param income_history [Array<FinchAPI::Models::Income, nil>, nil] Body param: The array of income history.
        #
        # @param is_active [Boolean, nil] Body param: `true` if the individual an an active employee or contractor at the
        #
        # @param key_employee [Boolean, nil] Body param: IRS flag indicating whether the employee is classified as a Key Empl
        #
        # @param last_name [String, nil] Body param: The legal last name of the individual.
        #
        # @param latest_rehire_date [String, nil] Body param
        #
        # @param location [FinchAPI::Models::Location, nil] Body param
        #
        # @param manager [FinchAPI::Models::Sandbox::EmploymentUpdateParams::Manager, nil] Body param: The manager object representing the manager of the individual within
        #
        # @param middle_name [String, nil] Body param: The legal middle name of the individual.
        #
        # @param source_id [String, nil] Body param: The source system's unique employment identifier for this individual
        #
        # @param start_date [String, nil] Body param
        #
        # @param title [String, nil] Body param: The current title of the individual.
        #
        # @param union_code [String, nil] Body param: The code identifying the union the employee is a member of, as confi
        #
        # @param union_local [String, nil] Body param: The local chapter or local number within the employee's union.
        #
        # @param request_options [FinchAPI::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [FinchAPI::Models::Sandbox::EmploymentUpdateResponse]
        #
        # @see FinchAPI::Models::Sandbox::EmploymentUpdateParams
        def update(individual_id, params = {})
          query_params = [:entity_ids]
          parsed, options = FinchAPI::Sandbox::EmploymentUpdateParams.dump_request(params)
          query = FinchAPI::Internal::Util.encode_query_params(parsed.slice(*query_params))
          @client.request(
            method: :put,
            path: ["sandbox/employment/%1$s", individual_id],
            query: query,
            body: parsed.except(*query_params),
            model: FinchAPI::Models::Sandbox::EmploymentUpdateResponse,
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
