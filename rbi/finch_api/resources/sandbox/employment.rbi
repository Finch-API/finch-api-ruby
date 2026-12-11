# typed: strong

module FinchAPI
  module Resources
    class Sandbox
      class Employment
        # Update sandbox employment
        sig do
          params(
            individual_id: String,
            entity_ids: T::Array[String],
            benefit_eligibility_class: T.nilable(String),
            class_code: T.nilable(String),
            custom_fields:
              T.nilable(
                T::Array[
                  FinchAPI::Sandbox::EmploymentUpdateParams::CustomField::OrHash
                ]
              ),
            department:
              T.nilable(
                FinchAPI::Sandbox::EmploymentUpdateParams::Department::OrHash
              ),
            employment:
              T.nilable(
                FinchAPI::Sandbox::EmploymentUpdateParams::Employment::OrHash
              ),
            employment_status:
              T.nilable(
                FinchAPI::Sandbox::EmploymentUpdateParams::EmploymentStatus::OrSymbol
              ),
            end_date: T.nilable(String),
            first_name: T.nilable(String),
            flsa_status:
              T.nilable(
                FinchAPI::Sandbox::EmploymentUpdateParams::FlsaStatus::OrSymbol
              ),
            highly_compensated_employee: T.nilable(T::Boolean),
            income: T.nilable(FinchAPI::Income::OrHash),
            income_history:
              T.nilable(T::Array[T.nilable(FinchAPI::Income::OrHash)]),
            is_active: T.nilable(T::Boolean),
            key_employee: T.nilable(T::Boolean),
            last_name: T.nilable(String),
            latest_rehire_date: T.nilable(String),
            location: T.nilable(FinchAPI::Location::OrHash),
            manager:
              T.nilable(
                FinchAPI::Sandbox::EmploymentUpdateParams::Manager::OrHash
              ),
            middle_name: T.nilable(String),
            source_id: T.nilable(String),
            start_date: T.nilable(String),
            title: T.nilable(String),
            union_code: T.nilable(String),
            union_local: T.nilable(String),
            request_options: FinchAPI::RequestOptions::OrHash
          ).returns(FinchAPI::Models::Sandbox::EmploymentUpdateResponse)
        end
        def update(
          # Path param
          individual_id,
          # Query param: The entity IDs to specify which entities' data to access. Provide
          # exactly one entity ID per request; a maximum of one is accepted. Required when
          # the connection has more than one entity — omitting it returns a `400`
          # `invalid_request_error`. Optional for single-entity connections.
          entity_ids: nil,
          # Body param: The employer defined benefit eligibility class that groups an
          # employee into a set of eligible benefit plans, as stored by the provider. Null
          # when not configured.
          benefit_eligibility_class: nil,
          # Body param: Worker's compensation classification code for this employee
          class_code: nil,
          # Body param: Custom fields for the individual. These are fields which are defined
          # by the employer in the system. Custom fields are not currently supported for
          # assisted connections.
          custom_fields: nil,
          # Body param: The department object.
          department: nil,
          # Body param: The employment object.
          employment: nil,
          # Body param: The detailed employment status of the individual.
          employment_status: nil,
          # Body param
          end_date: nil,
          # Body param: The legal first name of the individual.
          first_name: nil,
          # Body param: The FLSA status of the individual. Available options: `exempt`,
          # `non_exempt`, `unknown`.
          flsa_status: nil,
          # Body param: IRS flag indicating whether the employee is classified as a Highly
          # Compensated Employee for nondiscrimination testing purposes (ADP/ACP tests).
          # US-only.
          highly_compensated_employee: nil,
          # Body param: The employee's income as reported by the provider. This may not
          # always be annualized income, but may be in units of bi-weekly, semi-monthly,
          # daily, etc, depending on what information the provider returns.
          income: nil,
          # Body param: The array of income history.
          income_history: nil,
          # Body param: `true` if the individual an an active employee or contractor at the
          # company.
          is_active: nil,
          # Body param: IRS flag indicating whether the employee is classified as a Key
          # Employee for top-heavy testing purposes. US-only.
          key_employee: nil,
          # Body param: The legal last name of the individual.
          last_name: nil,
          # Body param
          latest_rehire_date: nil,
          # Body param
          location: nil,
          # Body param: The manager object representing the manager of the individual within
          # the org.
          manager: nil,
          # Body param: The legal middle name of the individual.
          middle_name: nil,
          # Body param: The source system's unique employment identifier for this individual
          source_id: nil,
          # Body param
          start_date: nil,
          # Body param: The current title of the individual.
          title: nil,
          # Body param: The code identifying the union the employee is a member of, as
          # configured in the payroll system.
          union_code: nil,
          # Body param: The local chapter or local number within the employee's union.
          union_local: nil,
          request_options: {}
        )
        end

        # @api private
        sig { params(client: FinchAPI::Client).returns(T.attached_class) }
        def self.new(client:)
        end
      end
    end
  end
end
