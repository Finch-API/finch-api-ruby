# frozen_string_literal: true

module FinchAPI
  module Models
    module Sandbox
      # @see FinchAPI::Resources::Sandbox::Employment#update
      class EmploymentUpdateParams < FinchAPI::Internal::Type::BaseModel
        extend FinchAPI::Internal::Type::RequestParameters::Converter
        include FinchAPI::Internal::Type::RequestParameters

        # @!attribute individual_id
        #
        #   @return [String]
        required :individual_id, String

        # @!attribute entity_ids
        #   The entity IDs to specify which entities' data to access. Provide exactly one
        #   entity ID per request; a maximum of one is accepted. Required when the
        #   connection has more than one entity — omitting it returns a `400`
        #   `invalid_request_error`. Optional for single-entity connections.
        #
        #   @return [Array<String>, nil]
        optional :entity_ids, FinchAPI::Internal::Type::ArrayOf[String]

        # @!attribute benefit_eligibility_class
        #   The employer defined benefit eligibility class that groups an employee into a
        #   set of eligible benefit plans, as stored by the provider. Null when not
        #   configured.
        #
        #   @return [String, nil]
        optional :benefit_eligibility_class, String, nil?: true

        # @!attribute class_code
        #   Worker's compensation classification code for this employee
        #
        #   @return [String, nil]
        optional :class_code, String, nil?: true

        # @!attribute custom_fields
        #   Custom fields for the individual. These are fields which are defined by the
        #   employer in the system. Custom fields are not currently supported for assisted
        #   connections.
        #
        #   @return [Array<FinchAPI::Models::Sandbox::EmploymentUpdateParams::CustomField>, nil]
        optional :custom_fields,
                 -> {
                   FinchAPI::Internal::Type::ArrayOf[FinchAPI::Sandbox::EmploymentUpdateParams::CustomField]
                 },
                 nil?: true

        # @!attribute department
        #   The department object.
        #
        #   @return [FinchAPI::Models::Sandbox::EmploymentUpdateParams::Department, nil]
        optional :department, -> { FinchAPI::Sandbox::EmploymentUpdateParams::Department }, nil?: true

        # @!attribute employment
        #   The employment object.
        #
        #   @return [FinchAPI::Models::Sandbox::EmploymentUpdateParams::Employment, nil]
        optional :employment, -> { FinchAPI::Sandbox::EmploymentUpdateParams::Employment }, nil?: true

        # @!attribute employment_status
        #   The detailed employment status of the individual.
        #
        #   @return [Symbol, FinchAPI::Models::Sandbox::EmploymentUpdateParams::EmploymentStatus, nil]
        optional :employment_status,
                 enum: -> { FinchAPI::Sandbox::EmploymentUpdateParams::EmploymentStatus },
                 nil?: true

        # @!attribute end_date
        #
        #   @return [String, nil]
        optional :end_date, String, nil?: true

        # @!attribute first_name
        #   The legal first name of the individual.
        #
        #   @return [String, nil]
        optional :first_name, String, nil?: true

        # @!attribute flsa_status
        #   The FLSA status of the individual. Available options: `exempt`, `non_exempt`,
        #   `unknown`.
        #
        #   @return [Symbol, FinchAPI::Models::Sandbox::EmploymentUpdateParams::FlsaStatus, nil]
        optional :flsa_status, enum: -> { FinchAPI::Sandbox::EmploymentUpdateParams::FlsaStatus }, nil?: true

        # @!attribute highly_compensated_employee
        #   IRS flag indicating whether the employee is classified as a Highly Compensated
        #   Employee for nondiscrimination testing purposes (ADP/ACP tests). US-only.
        #
        #   @return [Boolean, nil]
        optional :highly_compensated_employee, FinchAPI::Internal::Type::Boolean, nil?: true

        # @!attribute income
        #   The employee's income as reported by the provider. This may not always be
        #   annualized income, but may be in units of bi-weekly, semi-monthly, daily, etc,
        #   depending on what information the provider returns.
        #
        #   @return [FinchAPI::Models::Income, nil]
        optional :income, -> { FinchAPI::Income }, nil?: true

        # @!attribute income_history
        #   The array of income history.
        #
        #   @return [Array<FinchAPI::Models::Income, nil>, nil]
        optional :income_history,
                 -> { FinchAPI::Internal::Type::ArrayOf[FinchAPI::Income, nil?: true] },
                 nil?: true

        # @!attribute is_active
        #   `true` if the individual an an active employee or contractor at the company.
        #
        #   @return [Boolean, nil]
        optional :is_active, FinchAPI::Internal::Type::Boolean, nil?: true

        # @!attribute key_employee
        #   IRS flag indicating whether the employee is classified as a Key Employee for
        #   top-heavy testing purposes. US-only.
        #
        #   @return [Boolean, nil]
        optional :key_employee, FinchAPI::Internal::Type::Boolean, nil?: true

        # @!attribute last_name
        #   The legal last name of the individual.
        #
        #   @return [String, nil]
        optional :last_name, String, nil?: true

        # @!attribute latest_rehire_date
        #
        #   @return [String, nil]
        optional :latest_rehire_date, String, nil?: true

        # @!attribute location
        #
        #   @return [FinchAPI::Models::Location, nil]
        optional :location, -> { FinchAPI::Location }, nil?: true

        # @!attribute manager
        #   The manager object representing the manager of the individual within the org.
        #
        #   @return [FinchAPI::Models::Sandbox::EmploymentUpdateParams::Manager, nil]
        optional :manager, -> { FinchAPI::Sandbox::EmploymentUpdateParams::Manager }, nil?: true

        # @!attribute middle_name
        #   The legal middle name of the individual.
        #
        #   @return [String, nil]
        optional :middle_name, String, nil?: true

        # @!attribute source_id
        #   The source system's unique employment identifier for this individual
        #
        #   @return [String, nil]
        optional :source_id, String, nil?: true

        # @!attribute start_date
        #
        #   @return [String, nil]
        optional :start_date, String, nil?: true

        # @!attribute title
        #   The current title of the individual.
        #
        #   @return [String, nil]
        optional :title, String, nil?: true

        # @!attribute union_code
        #   The code identifying the union the employee is a member of, as configured in the
        #   payroll system.
        #
        #   @return [String, nil]
        optional :union_code, String, nil?: true

        # @!attribute union_local
        #   The local chapter or local number within the employee's union.
        #
        #   @return [String, nil]
        optional :union_local, String, nil?: true

        # @!method initialize(individual_id:, entity_ids: nil, benefit_eligibility_class: nil, class_code: nil, custom_fields: nil, department: nil, employment: nil, employment_status: nil, end_date: nil, first_name: nil, flsa_status: nil, highly_compensated_employee: nil, income: nil, income_history: nil, is_active: nil, key_employee: nil, last_name: nil, latest_rehire_date: nil, location: nil, manager: nil, middle_name: nil, source_id: nil, start_date: nil, title: nil, union_code: nil, union_local: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {FinchAPI::Models::Sandbox::EmploymentUpdateParams} for more details.
        #
        #   @param individual_id [String]
        #
        #   @param entity_ids [Array<String>] The entity IDs to specify which entities' data to access. Provide exactly one en
        #
        #   @param benefit_eligibility_class [String, nil] The employer defined benefit eligibility class that groups an employee into a se
        #
        #   @param class_code [String, nil] Worker's compensation classification code for this employee
        #
        #   @param custom_fields [Array<FinchAPI::Models::Sandbox::EmploymentUpdateParams::CustomField>, nil] Custom fields for the individual. These are fields which are defined by the empl
        #
        #   @param department [FinchAPI::Models::Sandbox::EmploymentUpdateParams::Department, nil] The department object.
        #
        #   @param employment [FinchAPI::Models::Sandbox::EmploymentUpdateParams::Employment, nil] The employment object.
        #
        #   @param employment_status [Symbol, FinchAPI::Models::Sandbox::EmploymentUpdateParams::EmploymentStatus, nil] The detailed employment status of the individual.
        #
        #   @param end_date [String, nil]
        #
        #   @param first_name [String, nil] The legal first name of the individual.
        #
        #   @param flsa_status [Symbol, FinchAPI::Models::Sandbox::EmploymentUpdateParams::FlsaStatus, nil] The FLSA status of the individual. Available options: `exempt`, `non_exempt`, `u
        #
        #   @param highly_compensated_employee [Boolean, nil] IRS flag indicating whether the employee is classified as a Highly Compensated E
        #
        #   @param income [FinchAPI::Models::Income, nil] The employee's income as reported by the provider. This may not always be annual
        #
        #   @param income_history [Array<FinchAPI::Models::Income, nil>, nil] The array of income history.
        #
        #   @param is_active [Boolean, nil] `true` if the individual an an active employee or contractor at the company.
        #
        #   @param key_employee [Boolean, nil] IRS flag indicating whether the employee is classified as a Key Employee for top
        #
        #   @param last_name [String, nil] The legal last name of the individual.
        #
        #   @param latest_rehire_date [String, nil]
        #
        #   @param location [FinchAPI::Models::Location, nil]
        #
        #   @param manager [FinchAPI::Models::Sandbox::EmploymentUpdateParams::Manager, nil] The manager object representing the manager of the individual within the org.
        #
        #   @param middle_name [String, nil] The legal middle name of the individual.
        #
        #   @param source_id [String, nil] The source system's unique employment identifier for this individual
        #
        #   @param start_date [String, nil]
        #
        #   @param title [String, nil] The current title of the individual.
        #
        #   @param union_code [String, nil] The code identifying the union the employee is a member of, as configured in the
        #
        #   @param union_local [String, nil] The local chapter or local number within the employee's union.
        #
        #   @param request_options [FinchAPI::RequestOptions, Hash{Symbol=>Object}]

        class CustomField < FinchAPI::Internal::Type::BaseModel
          # @!attribute name
          #
          #   @return [String, nil]
          optional :name, String, nil?: true

          # @!attribute value
          #
          #   @return [String, Array<Object>, Object, Float, Boolean, nil]
          optional :value,
                   union: -> {
                     FinchAPI::Sandbox::EmploymentUpdateParams::CustomField::Value
                   },
                   nil?: true

          # @!method initialize(name: nil, value: nil)
          #   @param name [String, nil]
          #   @param value [String, Array<Object>, Object, Float, Boolean, nil]

          # @see FinchAPI::Models::Sandbox::EmploymentUpdateParams::CustomField#value
          module Value
            extend FinchAPI::Internal::Type::Union

            variant String

            variant -> { FinchAPI::Models::Sandbox::EmploymentUpdateParams::CustomField::Value::UnionMember1Array }

            variant FinchAPI::Internal::Type::Unknown

            variant Float

            variant FinchAPI::Internal::Type::Boolean

            # @!method self.variants
            #   @return [Array(String, Array<Object>, Object, Float, Boolean)]

            # @type [FinchAPI::Internal::Type::Converter]
            UnionMember1Array = FinchAPI::Internal::Type::ArrayOf[FinchAPI::Internal::Type::Unknown]
          end
        end

        class Department < FinchAPI::Internal::Type::BaseModel
          # @!attribute name
          #   The name of the department associated with the individual.
          #
          #   @return [String, nil]
          optional :name, String, nil?: true

          # @!method initialize(name: nil)
          #   The department object.
          #
          #   @param name [String, nil] The name of the department associated with the individual.
        end

        class Employment < FinchAPI::Internal::Type::BaseModel
          # @!attribute subtype
          #   The secondary employment type of the individual. Options: `full_time`,
          #   `part_time`, `intern`, `temp`, `seasonal` and `individual_contractor`.
          #
          #   @return [Symbol, FinchAPI::Models::Sandbox::EmploymentUpdateParams::Employment::Subtype, nil]
          optional :subtype,
                   enum: -> {
                     FinchAPI::Sandbox::EmploymentUpdateParams::Employment::Subtype
                   },
                   nil?: true

          # @!attribute type
          #   The main employment type of the individual.
          #
          #   @return [Symbol, FinchAPI::Models::Sandbox::EmploymentUpdateParams::Employment::Type, nil]
          optional :type, enum: -> { FinchAPI::Sandbox::EmploymentUpdateParams::Employment::Type }, nil?: true

          # @!method initialize(subtype: nil, type: nil)
          #   Some parameter documentations has been truncated, see
          #   {FinchAPI::Models::Sandbox::EmploymentUpdateParams::Employment} for more
          #   details.
          #
          #   The employment object.
          #
          #   @param subtype [Symbol, FinchAPI::Models::Sandbox::EmploymentUpdateParams::Employment::Subtype, nil] The secondary employment type of the individual. Options: `full_time`, `part_tim
          #
          #   @param type [Symbol, FinchAPI::Models::Sandbox::EmploymentUpdateParams::Employment::Type, nil] The main employment type of the individual.

          # The secondary employment type of the individual. Options: `full_time`,
          # `part_time`, `intern`, `temp`, `seasonal` and `individual_contractor`.
          #
          # @see FinchAPI::Models::Sandbox::EmploymentUpdateParams::Employment#subtype
          module Subtype
            extend FinchAPI::Internal::Type::Enum

            FULL_TIME = :full_time
            INTERN = :intern
            PART_TIME = :part_time
            TEMP = :temp
            SEASONAL = :seasonal
            INDIVIDUAL_CONTRACTOR = :individual_contractor

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The main employment type of the individual.
          #
          # @see FinchAPI::Models::Sandbox::EmploymentUpdateParams::Employment#type
          module Type
            extend FinchAPI::Internal::Type::Enum

            EMPLOYEE = :employee
            CONTRACTOR = :contractor

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # The detailed employment status of the individual.
        module EmploymentStatus
          extend FinchAPI::Internal::Type::Enum

          ACTIVE = :active
          DECEASED = :deceased
          LEAVE = :leave
          ONBOARDING = :onboarding
          PREHIRE = :prehire
          RETIRED = :retired
          TERMINATED = :terminated

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # The FLSA status of the individual. Available options: `exempt`, `non_exempt`,
        # `unknown`.
        module FlsaStatus
          extend FinchAPI::Internal::Type::Enum

          EXEMPT = :exempt
          NON_EXEMPT = :non_exempt
          UNKNOWN = :unknown

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        class Manager < FinchAPI::Internal::Type::BaseModel
          # @!attribute id
          #   A stable Finch `id` (UUID v4) for an individual in the company.
          #
          #   @return [String, nil]
          optional :id, String

          # @!method initialize(id: nil)
          #   The manager object representing the manager of the individual within the org.
          #
          #   @param id [String] A stable Finch `id` (UUID v4) for an individual in the company.
        end
      end
    end
  end
end
