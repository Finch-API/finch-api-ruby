# frozen_string_literal: true

module FinchAPI
  module Models
    module Sandbox
      # @see FinchAPI::Resources::Sandbox::Directory#create
      class DirectoryCreateParams < FinchAPI::Internal::Type::BaseModel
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

        # @!attribute body
        #   Array of individuals to create. Takes all combined fields from `/individual` and
        #   `/employment` endpoints. All fields are optional.
        #
        #   @return [Array<FinchAPI::Models::Sandbox::DirectoryCreateParams::Body>, nil]
        optional :body, -> { FinchAPI::Internal::Type::ArrayOf[FinchAPI::Sandbox::DirectoryCreateParams::Body] }

        # @!method initialize(entity_ids: nil, body: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {FinchAPI::Models::Sandbox::DirectoryCreateParams} for more details.
        #
        #   @param entity_ids [Array<String>] The entity IDs to specify which entities' data to access. Provide exactly one en
        #
        #   @param body [Array<FinchAPI::Models::Sandbox::DirectoryCreateParams::Body>] Array of individuals to create. Takes all combined fields from `/individual` and
        #
        #   @param request_options [FinchAPI::RequestOptions, Hash{Symbol=>Object}]

        class Body < FinchAPI::Internal::Type::BaseModel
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
          #   @return [Array<FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::CustomField>, nil]
          optional :custom_fields,
                   -> {
                     FinchAPI::Internal::Type::ArrayOf[FinchAPI::Sandbox::DirectoryCreateParams::Body::CustomField]
                   },
                   nil?: true

          # @!attribute department
          #   The department object.
          #
          #   @return [FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::Department, nil]
          optional :department, -> { FinchAPI::Sandbox::DirectoryCreateParams::Body::Department }, nil?: true

          # @!attribute dob
          #
          #   @return [String, nil]
          optional :dob, String, nil?: true

          # @!attribute emails
          #
          #   @return [Array<FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::Email>, nil]
          optional :emails,
                   -> {
                     FinchAPI::Internal::Type::ArrayOf[FinchAPI::Sandbox::DirectoryCreateParams::Body::Email]
                   },
                   nil?: true

          # @!attribute employment
          #   The employment object.
          #
          #   @return [FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::Employment, nil]
          optional :employment, -> { FinchAPI::Sandbox::DirectoryCreateParams::Body::Employment }, nil?: true

          # @!attribute employment_status
          #   The detailed employment status of the individual.
          #
          #   @return [Symbol, FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::EmploymentStatus, nil]
          optional :employment_status,
                   enum: -> { FinchAPI::Sandbox::DirectoryCreateParams::Body::EmploymentStatus },
                   nil?: true

          # @!attribute encrypted_ssn
          #   Social Security Number of the individual in **encrypted** format. This field is
          #   only available with the `ssn` scope enabled and the
          #   `options: { include: ['ssn'] }` param set in the body.
          #
          #   @return [String, nil]
          optional :encrypted_ssn, String, nil?: true

          # @!attribute end_date
          #
          #   @return [String, nil]
          optional :end_date, String, nil?: true

          # @!attribute ethnicity
          #   The EEOC-defined ethnicity of the individual.
          #
          #   @return [Symbol, FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::Ethnicity, nil]
          optional :ethnicity,
                   enum: -> {
                     FinchAPI::Sandbox::DirectoryCreateParams::Body::Ethnicity
                   },
                   nil?: true

          # @!attribute first_name
          #   The legal first name of the individual.
          #
          #   @return [String, nil]
          optional :first_name, String, nil?: true

          # @!attribute flsa_status
          #   The FLSA status of the individual. Available options: `exempt`, `non_exempt`,
          #   `unknown`.
          #
          #   @return [Symbol, FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::FlsaStatus, nil]
          optional :flsa_status,
                   enum: -> {
                     FinchAPI::Sandbox::DirectoryCreateParams::Body::FlsaStatus
                   },
                   nil?: true

          # @!attribute gender
          #   The gender of the individual.
          #
          #   @return [Symbol, FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::Gender, nil]
          optional :gender, enum: -> { FinchAPI::Sandbox::DirectoryCreateParams::Body::Gender }, nil?: true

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
          #   @return [FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::Manager, nil]
          optional :manager, -> { FinchAPI::Sandbox::DirectoryCreateParams::Body::Manager }, nil?: true

          # @!attribute marital_status
          #   The employee's marital status, used for beneficiary designation and spousal
          #   consent workflows.
          #
          #   @return [Symbol, FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::MaritalStatus, nil]
          optional :marital_status,
                   enum: -> { FinchAPI::Sandbox::DirectoryCreateParams::Body::MaritalStatus },
                   nil?: true

          # @!attribute middle_name
          #   The legal middle name of the individual.
          #
          #   @return [String, nil]
          optional :middle_name, String, nil?: true

          # @!attribute phone_numbers
          #
          #   @return [Array<FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::PhoneNumber, nil>, nil]
          optional :phone_numbers,
                   -> {
                     FinchAPI::Internal::Type::ArrayOf[FinchAPI::Sandbox::DirectoryCreateParams::Body::PhoneNumber,
                                                       nil?: true]
                   },
                   nil?: true

          # @!attribute preferred_name
          #   The preferred name of the individual.
          #
          #   @return [String, nil]
          optional :preferred_name, String, nil?: true

          # @!attribute residence
          #
          #   @return [FinchAPI::Models::Location, nil]
          optional :residence, -> { FinchAPI::Location }, nil?: true

          # @!attribute source_id
          #   The source system's unique employment identifier for this individual
          #
          #   @return [String, nil]
          optional :source_id, String, nil?: true

          # @!attribute ssn
          #   Social Security Number of the individual. This field is only available with the
          #   `ssn` scope enabled and the `options: { include: ['ssn'] }` param set in the
          #   body.
          #   [Click here to learn more about enabling the SSN field](/developer-resources/Enable-SSN-Field).
          #
          #   @return [String, nil]
          optional :ssn, String, nil?: true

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

          # @!method initialize(benefit_eligibility_class: nil, class_code: nil, custom_fields: nil, department: nil, dob: nil, emails: nil, employment: nil, employment_status: nil, encrypted_ssn: nil, end_date: nil, ethnicity: nil, first_name: nil, flsa_status: nil, gender: nil, highly_compensated_employee: nil, income: nil, income_history: nil, is_active: nil, key_employee: nil, last_name: nil, latest_rehire_date: nil, location: nil, manager: nil, marital_status: nil, middle_name: nil, phone_numbers: nil, preferred_name: nil, residence: nil, source_id: nil, ssn: nil, start_date: nil, title: nil, union_code: nil, union_local: nil)
          #   Some parameter documentations has been truncated, see
          #   {FinchAPI::Models::Sandbox::DirectoryCreateParams::Body} for more details.
          #
          #   @param benefit_eligibility_class [String, nil] The employer defined benefit eligibility class that groups an employee into a se
          #
          #   @param class_code [String, nil] Worker's compensation classification code for this employee
          #
          #   @param custom_fields [Array<FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::CustomField>, nil] Custom fields for the individual. These are fields which are defined by the empl
          #
          #   @param department [FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::Department, nil] The department object.
          #
          #   @param dob [String, nil]
          #
          #   @param emails [Array<FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::Email>, nil]
          #
          #   @param employment [FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::Employment, nil] The employment object.
          #
          #   @param employment_status [Symbol, FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::EmploymentStatus, nil] The detailed employment status of the individual.
          #
          #   @param encrypted_ssn [String, nil] Social Security Number of the individual in **encrypted** format. This field is
          #
          #   @param end_date [String, nil]
          #
          #   @param ethnicity [Symbol, FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::Ethnicity, nil] The EEOC-defined ethnicity of the individual.
          #
          #   @param first_name [String, nil] The legal first name of the individual.
          #
          #   @param flsa_status [Symbol, FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::FlsaStatus, nil] The FLSA status of the individual. Available options: `exempt`, `non_exempt`, `u
          #
          #   @param gender [Symbol, FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::Gender, nil] The gender of the individual.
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
          #   @param manager [FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::Manager, nil] The manager object representing the manager of the individual within the org.
          #
          #   @param marital_status [Symbol, FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::MaritalStatus, nil] The employee's marital status, used for beneficiary designation and spousal cons
          #
          #   @param middle_name [String, nil] The legal middle name of the individual.
          #
          #   @param phone_numbers [Array<FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::PhoneNumber, nil>, nil]
          #
          #   @param preferred_name [String, nil] The preferred name of the individual.
          #
          #   @param residence [FinchAPI::Models::Location, nil]
          #
          #   @param source_id [String, nil] The source system's unique employment identifier for this individual
          #
          #   @param ssn [String, nil] Social Security Number of the individual. This field is only available with the
          #
          #   @param start_date [String, nil]
          #
          #   @param title [String, nil] The current title of the individual.
          #
          #   @param union_code [String, nil] The code identifying the union the employee is a member of, as configured in the
          #
          #   @param union_local [String, nil] The local chapter or local number within the employee's union.

          class CustomField < FinchAPI::Internal::Type::BaseModel
            # @!attribute name
            #
            #   @return [String, nil]
            optional :name, String, nil?: true

            # @!attribute value
            #
            #   @return [String, Array<Object>, Object, Float, Boolean, nil]
            optional :value,
                     union: -> { FinchAPI::Sandbox::DirectoryCreateParams::Body::CustomField::Value },
                     nil?: true

            # @!method initialize(name: nil, value: nil)
            #   @param name [String, nil]
            #   @param value [String, Array<Object>, Object, Float, Boolean, nil]

            # @see FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::CustomField#value
            module Value
              extend FinchAPI::Internal::Type::Union

              variant String

              variant -> { FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::CustomField::Value::UnionMember1Array }

              variant FinchAPI::Internal::Type::Unknown

              variant Float

              variant FinchAPI::Internal::Type::Boolean

              # @!method self.variants
              #   @return [Array(String, Array<Object>, Object, Float, Boolean)]

              # @type [FinchAPI::Internal::Type::Converter]
              UnionMember1Array = FinchAPI::Internal::Type::ArrayOf[FinchAPI::Internal::Type::Unknown]
            end
          end

          # @see FinchAPI::Models::Sandbox::DirectoryCreateParams::Body#department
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

          class Email < FinchAPI::Internal::Type::BaseModel
            # @!attribute data
            #
            #   @return [String, nil]
            optional :data, String

            # @!attribute type
            #
            #   @return [Symbol, FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::Email::Type, nil]
            optional :type,
                     enum: -> {
                       FinchAPI::Sandbox::DirectoryCreateParams::Body::Email::Type
                     },
                     nil?: true

            # @!method initialize(data: nil, type: nil)
            #   @param data [String]
            #   @param type [Symbol, FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::Email::Type, nil]

            # @see FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::Email#type
            module Type
              extend FinchAPI::Internal::Type::Enum

              WORK = :work
              PERSONAL = :personal

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see FinchAPI::Models::Sandbox::DirectoryCreateParams::Body#employment
          class Employment < FinchAPI::Internal::Type::BaseModel
            # @!attribute subtype
            #   The secondary employment type of the individual. Options: `full_time`,
            #   `part_time`, `intern`, `temp`, `seasonal` and `individual_contractor`.
            #
            #   @return [Symbol, FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::Employment::Subtype, nil]
            optional :subtype,
                     enum: -> { FinchAPI::Sandbox::DirectoryCreateParams::Body::Employment::Subtype },
                     nil?: true

            # @!attribute type
            #   The main employment type of the individual.
            #
            #   @return [Symbol, FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::Employment::Type, nil]
            optional :type,
                     enum: -> {
                       FinchAPI::Sandbox::DirectoryCreateParams::Body::Employment::Type
                     },
                     nil?: true

            # @!method initialize(subtype: nil, type: nil)
            #   Some parameter documentations has been truncated, see
            #   {FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::Employment} for more
            #   details.
            #
            #   The employment object.
            #
            #   @param subtype [Symbol, FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::Employment::Subtype, nil] The secondary employment type of the individual. Options: `full_time`, `part_tim
            #
            #   @param type [Symbol, FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::Employment::Type, nil] The main employment type of the individual.

            # The secondary employment type of the individual. Options: `full_time`,
            # `part_time`, `intern`, `temp`, `seasonal` and `individual_contractor`.
            #
            # @see FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::Employment#subtype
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
            # @see FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::Employment#type
            module Type
              extend FinchAPI::Internal::Type::Enum

              EMPLOYEE = :employee
              CONTRACTOR = :contractor

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # The detailed employment status of the individual.
          #
          # @see FinchAPI::Models::Sandbox::DirectoryCreateParams::Body#employment_status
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

          # The EEOC-defined ethnicity of the individual.
          #
          # @see FinchAPI::Models::Sandbox::DirectoryCreateParams::Body#ethnicity
          module Ethnicity
            extend FinchAPI::Internal::Type::Enum

            ASIAN = :asian
            WHITE = :white
            BLACK_OR_AFRICAN_AMERICAN = :black_or_african_american
            NATIVE_HAWAIIAN_OR_PACIFIC_ISLANDER = :native_hawaiian_or_pacific_islander
            AMERICAN_INDIAN_OR_ALASKA_NATIVE = :american_indian_or_alaska_native
            HISPANIC_OR_LATINO = :hispanic_or_latino
            TWO_OR_MORE_RACES = :two_or_more_races
            DECLINE_TO_SPECIFY = :decline_to_specify

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The FLSA status of the individual. Available options: `exempt`, `non_exempt`,
          # `unknown`.
          #
          # @see FinchAPI::Models::Sandbox::DirectoryCreateParams::Body#flsa_status
          module FlsaStatus
            extend FinchAPI::Internal::Type::Enum

            EXEMPT = :exempt
            NON_EXEMPT = :non_exempt
            UNKNOWN = :unknown

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The gender of the individual.
          #
          # @see FinchAPI::Models::Sandbox::DirectoryCreateParams::Body#gender
          module Gender
            extend FinchAPI::Internal::Type::Enum

            FEMALE = :female
            MALE = :male
            OTHER = :other
            DECLINE_TO_SPECIFY = :decline_to_specify

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see FinchAPI::Models::Sandbox::DirectoryCreateParams::Body#manager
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

          # The employee's marital status, used for beneficiary designation and spousal
          # consent workflows.
          #
          # @see FinchAPI::Models::Sandbox::DirectoryCreateParams::Body#marital_status
          module MaritalStatus
            extend FinchAPI::Internal::Type::Enum

            SINGLE = :single
            MARRIED = :married
            DIVORCED = :divorced
            WIDOWED = :widowed
            DOMESTIC_PARTNER = :domestic_partner
            UNKNOWN = :unknown

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          class PhoneNumber < FinchAPI::Internal::Type::BaseModel
            # @!attribute data
            #   The phone number. Format: E.164, with extension where applicable, e.g.
            #   `+NNNNNNNNNNN xExtension`. If the number cannot be parsed, the raw value from
            #   the provider is returned.
            #
            #   @return [String, nil]
            optional :data, String, nil?: true

            # @!attribute type
            #
            #   @return [Symbol, FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::PhoneNumber::Type, nil]
            optional :type,
                     enum: -> {
                       FinchAPI::Sandbox::DirectoryCreateParams::Body::PhoneNumber::Type
                     },
                     nil?: true

            # @!method initialize(data: nil, type: nil)
            #   Some parameter documentations has been truncated, see
            #   {FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::PhoneNumber} for more
            #   details.
            #
            #   @param data [String, nil] The phone number. Format: E.164, with extension where applicable, e.g. `+NNNNNNN
            #
            #   @param type [Symbol, FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::PhoneNumber::Type, nil]

            # @see FinchAPI::Models::Sandbox::DirectoryCreateParams::Body::PhoneNumber#type
            module Type
              extend FinchAPI::Internal::Type::Enum

              WORK = :work
              PERSONAL = :personal

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end
      end
    end
  end
end
