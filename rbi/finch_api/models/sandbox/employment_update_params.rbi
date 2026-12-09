# typed: strong

module FinchAPI
  module Models
    module Sandbox
      class EmploymentUpdateParams < FinchAPI::Internal::Type::BaseModel
        extend FinchAPI::Internal::Type::RequestParameters::Converter
        include FinchAPI::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              FinchAPI::Sandbox::EmploymentUpdateParams,
              FinchAPI::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :individual_id

        # The entity IDs to specify which entities' data to access. Provide exactly one
        # entity ID per request; a maximum of one is accepted. Required when the
        # connection has more than one entity — omitting it returns a `400`
        # `invalid_request_error`. Optional for single-entity connections.
        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :entity_ids

        sig { params(entity_ids: T::Array[String]).void }
        attr_writer :entity_ids

        # The employer defined benefit eligibility class that groups an employee into a
        # set of eligible benefit plans, as stored by the provider. Null when not
        # configured.
        sig { returns(T.nilable(String)) }
        attr_accessor :benefit_eligibility_class

        # Worker's compensation classification code for this employee
        sig { returns(T.nilable(String)) }
        attr_accessor :class_code

        # Custom fields for the individual. These are fields which are defined by the
        # employer in the system. Custom fields are not currently supported for assisted
        # connections.
        sig do
          returns(
            T.nilable(
              T::Array[FinchAPI::Sandbox::EmploymentUpdateParams::CustomField]
            )
          )
        end
        attr_accessor :custom_fields

        # The department object.
        sig do
          returns(
            T.nilable(FinchAPI::Sandbox::EmploymentUpdateParams::Department)
          )
        end
        attr_reader :department

        sig do
          params(
            department:
              T.nilable(
                FinchAPI::Sandbox::EmploymentUpdateParams::Department::OrHash
              )
          ).void
        end
        attr_writer :department

        # The employment object.
        sig do
          returns(
            T.nilable(FinchAPI::Sandbox::EmploymentUpdateParams::Employment)
          )
        end
        attr_reader :employment

        sig do
          params(
            employment:
              T.nilable(
                FinchAPI::Sandbox::EmploymentUpdateParams::Employment::OrHash
              )
          ).void
        end
        attr_writer :employment

        # The detailed employment status of the individual.
        sig do
          returns(
            T.nilable(
              FinchAPI::Sandbox::EmploymentUpdateParams::EmploymentStatus::OrSymbol
            )
          )
        end
        attr_accessor :employment_status

        sig { returns(T.nilable(String)) }
        attr_accessor :end_date

        # The legal first name of the individual.
        sig { returns(T.nilable(String)) }
        attr_accessor :first_name

        # The FLSA status of the individual. Available options: `exempt`, `non_exempt`,
        # `unknown`.
        sig do
          returns(
            T.nilable(
              FinchAPI::Sandbox::EmploymentUpdateParams::FlsaStatus::OrSymbol
            )
          )
        end
        attr_accessor :flsa_status

        # IRS flag indicating whether the employee is classified as a Highly Compensated
        # Employee for nondiscrimination testing purposes (ADP/ACP tests). US-only.
        sig { returns(T.nilable(T::Boolean)) }
        attr_accessor :highly_compensated_employee

        # The employee's income as reported by the provider. This may not always be
        # annualized income, but may be in units of bi-weekly, semi-monthly, daily, etc,
        # depending on what information the provider returns.
        sig { returns(T.nilable(FinchAPI::Income)) }
        attr_reader :income

        sig { params(income: T.nilable(FinchAPI::Income::OrHash)).void }
        attr_writer :income

        # The array of income history.
        sig { returns(T.nilable(T::Array[T.nilable(FinchAPI::Income)])) }
        attr_accessor :income_history

        # `true` if the individual an an active employee or contractor at the company.
        sig { returns(T.nilable(T::Boolean)) }
        attr_accessor :is_active

        # IRS flag indicating whether the employee is classified as a Key Employee for
        # top-heavy testing purposes. US-only.
        sig { returns(T.nilable(T::Boolean)) }
        attr_accessor :key_employee

        # The legal last name of the individual.
        sig { returns(T.nilable(String)) }
        attr_accessor :last_name

        sig { returns(T.nilable(String)) }
        attr_accessor :latest_rehire_date

        sig { returns(T.nilable(FinchAPI::Location)) }
        attr_reader :location

        sig { params(location: T.nilable(FinchAPI::Location::OrHash)).void }
        attr_writer :location

        # The manager object representing the manager of the individual within the org.
        sig do
          returns(T.nilable(FinchAPI::Sandbox::EmploymentUpdateParams::Manager))
        end
        attr_reader :manager

        sig do
          params(
            manager:
              T.nilable(
                FinchAPI::Sandbox::EmploymentUpdateParams::Manager::OrHash
              )
          ).void
        end
        attr_writer :manager

        # The legal middle name of the individual.
        sig { returns(T.nilable(String)) }
        attr_accessor :middle_name

        # The source system's unique employment identifier for this individual
        sig { returns(T.nilable(String)) }
        attr_accessor :source_id

        sig { returns(T.nilable(String)) }
        attr_accessor :start_date

        # The current title of the individual.
        sig { returns(T.nilable(String)) }
        attr_accessor :title

        # The code identifying the union the employee is a member of, as configured in the
        # payroll system.
        sig { returns(T.nilable(String)) }
        attr_accessor :union_code

        # The local chapter or local number within the employee's union.
        sig { returns(T.nilable(String)) }
        attr_accessor :union_local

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
          ).returns(T.attached_class)
        end
        def self.new(
          individual_id:,
          # The entity IDs to specify which entities' data to access. Provide exactly one
          # entity ID per request; a maximum of one is accepted. Required when the
          # connection has more than one entity — omitting it returns a `400`
          # `invalid_request_error`. Optional for single-entity connections.
          entity_ids: nil,
          # The employer defined benefit eligibility class that groups an employee into a
          # set of eligible benefit plans, as stored by the provider. Null when not
          # configured.
          benefit_eligibility_class: nil,
          # Worker's compensation classification code for this employee
          class_code: nil,
          # Custom fields for the individual. These are fields which are defined by the
          # employer in the system. Custom fields are not currently supported for assisted
          # connections.
          custom_fields: nil,
          # The department object.
          department: nil,
          # The employment object.
          employment: nil,
          # The detailed employment status of the individual.
          employment_status: nil,
          end_date: nil,
          # The legal first name of the individual.
          first_name: nil,
          # The FLSA status of the individual. Available options: `exempt`, `non_exempt`,
          # `unknown`.
          flsa_status: nil,
          # IRS flag indicating whether the employee is classified as a Highly Compensated
          # Employee for nondiscrimination testing purposes (ADP/ACP tests). US-only.
          highly_compensated_employee: nil,
          # The employee's income as reported by the provider. This may not always be
          # annualized income, but may be in units of bi-weekly, semi-monthly, daily, etc,
          # depending on what information the provider returns.
          income: nil,
          # The array of income history.
          income_history: nil,
          # `true` if the individual an an active employee or contractor at the company.
          is_active: nil,
          # IRS flag indicating whether the employee is classified as a Key Employee for
          # top-heavy testing purposes. US-only.
          key_employee: nil,
          # The legal last name of the individual.
          last_name: nil,
          latest_rehire_date: nil,
          location: nil,
          # The manager object representing the manager of the individual within the org.
          manager: nil,
          # The legal middle name of the individual.
          middle_name: nil,
          # The source system's unique employment identifier for this individual
          source_id: nil,
          start_date: nil,
          # The current title of the individual.
          title: nil,
          # The code identifying the union the employee is a member of, as configured in the
          # payroll system.
          union_code: nil,
          # The local chapter or local number within the employee's union.
          union_local: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              individual_id: String,
              entity_ids: T::Array[String],
              benefit_eligibility_class: T.nilable(String),
              class_code: T.nilable(String),
              custom_fields:
                T.nilable(
                  T::Array[
                    FinchAPI::Sandbox::EmploymentUpdateParams::CustomField
                  ]
                ),
              department:
                T.nilable(
                  FinchAPI::Sandbox::EmploymentUpdateParams::Department
                ),
              employment:
                T.nilable(
                  FinchAPI::Sandbox::EmploymentUpdateParams::Employment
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
              income: T.nilable(FinchAPI::Income),
              income_history: T.nilable(T::Array[T.nilable(FinchAPI::Income)]),
              is_active: T.nilable(T::Boolean),
              key_employee: T.nilable(T::Boolean),
              last_name: T.nilable(String),
              latest_rehire_date: T.nilable(String),
              location: T.nilable(FinchAPI::Location),
              manager:
                T.nilable(FinchAPI::Sandbox::EmploymentUpdateParams::Manager),
              middle_name: T.nilable(String),
              source_id: T.nilable(String),
              start_date: T.nilable(String),
              title: T.nilable(String),
              union_code: T.nilable(String),
              union_local: T.nilable(String),
              request_options: FinchAPI::RequestOptions
            }
          )
        end
        def to_hash
        end

        class CustomField < FinchAPI::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                FinchAPI::Sandbox::EmploymentUpdateParams::CustomField,
                FinchAPI::Internal::AnyHash
              )
            end

          sig { returns(T.nilable(String)) }
          attr_accessor :name

          sig do
            returns(
              T.nilable(
                FinchAPI::Sandbox::EmploymentUpdateParams::CustomField::Value::Variants
              )
            )
          end
          attr_accessor :value

          sig do
            params(
              name: T.nilable(String),
              value:
                T.nilable(
                  FinchAPI::Sandbox::EmploymentUpdateParams::CustomField::Value::Variants
                )
            ).returns(T.attached_class)
          end
          def self.new(name: nil, value: nil)
          end

          sig do
            override.returns(
              {
                name: T.nilable(String),
                value:
                  T.nilable(
                    FinchAPI::Sandbox::EmploymentUpdateParams::CustomField::Value::Variants
                  )
              }
            )
          end
          def to_hash
          end

          module Value
            extend FinchAPI::Internal::Type::Union

            Variants =
              T.type_alias do
                T.nilable(
                  T.any(
                    String,
                    T::Array[T.anything],
                    T.anything,
                    Float,
                    T::Boolean
                  )
                )
              end

            sig do
              override.returns(
                T::Array[
                  FinchAPI::Sandbox::EmploymentUpdateParams::CustomField::Value::Variants
                ]
              )
            end
            def self.variants
            end

            UnionMember1Array =
              T.let(
                FinchAPI::Internal::Type::ArrayOf[
                  FinchAPI::Internal::Type::Unknown
                ],
                FinchAPI::Internal::Type::Converter
              )
          end
        end

        class Department < FinchAPI::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                FinchAPI::Sandbox::EmploymentUpdateParams::Department,
                FinchAPI::Internal::AnyHash
              )
            end

          # The name of the department associated with the individual.
          sig { returns(T.nilable(String)) }
          attr_accessor :name

          # The department object.
          sig { params(name: T.nilable(String)).returns(T.attached_class) }
          def self.new(
            # The name of the department associated with the individual.
            name: nil
          )
          end

          sig { override.returns({ name: T.nilable(String) }) }
          def to_hash
          end
        end

        class Employment < FinchAPI::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                FinchAPI::Sandbox::EmploymentUpdateParams::Employment,
                FinchAPI::Internal::AnyHash
              )
            end

          # The secondary employment type of the individual. Options: `full_time`,
          # `part_time`, `intern`, `temp`, `seasonal` and `individual_contractor`.
          sig do
            returns(
              T.nilable(
                FinchAPI::Sandbox::EmploymentUpdateParams::Employment::Subtype::OrSymbol
              )
            )
          end
          attr_accessor :subtype

          # The main employment type of the individual.
          sig do
            returns(
              T.nilable(
                FinchAPI::Sandbox::EmploymentUpdateParams::Employment::Type::OrSymbol
              )
            )
          end
          attr_accessor :type

          # The employment object.
          sig do
            params(
              subtype:
                T.nilable(
                  FinchAPI::Sandbox::EmploymentUpdateParams::Employment::Subtype::OrSymbol
                ),
              type:
                T.nilable(
                  FinchAPI::Sandbox::EmploymentUpdateParams::Employment::Type::OrSymbol
                )
            ).returns(T.attached_class)
          end
          def self.new(
            # The secondary employment type of the individual. Options: `full_time`,
            # `part_time`, `intern`, `temp`, `seasonal` and `individual_contractor`.
            subtype: nil,
            # The main employment type of the individual.
            type: nil
          )
          end

          sig do
            override.returns(
              {
                subtype:
                  T.nilable(
                    FinchAPI::Sandbox::EmploymentUpdateParams::Employment::Subtype::OrSymbol
                  ),
                type:
                  T.nilable(
                    FinchAPI::Sandbox::EmploymentUpdateParams::Employment::Type::OrSymbol
                  )
              }
            )
          end
          def to_hash
          end

          # The secondary employment type of the individual. Options: `full_time`,
          # `part_time`, `intern`, `temp`, `seasonal` and `individual_contractor`.
          module Subtype
            extend FinchAPI::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  FinchAPI::Sandbox::EmploymentUpdateParams::Employment::Subtype
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            FULL_TIME =
              T.let(
                :full_time,
                FinchAPI::Sandbox::EmploymentUpdateParams::Employment::Subtype::TaggedSymbol
              )
            INTERN =
              T.let(
                :intern,
                FinchAPI::Sandbox::EmploymentUpdateParams::Employment::Subtype::TaggedSymbol
              )
            PART_TIME =
              T.let(
                :part_time,
                FinchAPI::Sandbox::EmploymentUpdateParams::Employment::Subtype::TaggedSymbol
              )
            TEMP =
              T.let(
                :temp,
                FinchAPI::Sandbox::EmploymentUpdateParams::Employment::Subtype::TaggedSymbol
              )
            SEASONAL =
              T.let(
                :seasonal,
                FinchAPI::Sandbox::EmploymentUpdateParams::Employment::Subtype::TaggedSymbol
              )
            INDIVIDUAL_CONTRACTOR =
              T.let(
                :individual_contractor,
                FinchAPI::Sandbox::EmploymentUpdateParams::Employment::Subtype::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  FinchAPI::Sandbox::EmploymentUpdateParams::Employment::Subtype::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # The main employment type of the individual.
          module Type
            extend FinchAPI::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  FinchAPI::Sandbox::EmploymentUpdateParams::Employment::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            EMPLOYEE =
              T.let(
                :employee,
                FinchAPI::Sandbox::EmploymentUpdateParams::Employment::Type::TaggedSymbol
              )
            CONTRACTOR =
              T.let(
                :contractor,
                FinchAPI::Sandbox::EmploymentUpdateParams::Employment::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  FinchAPI::Sandbox::EmploymentUpdateParams::Employment::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        # The detailed employment status of the individual.
        module EmploymentStatus
          extend FinchAPI::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                FinchAPI::Sandbox::EmploymentUpdateParams::EmploymentStatus
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ACTIVE =
            T.let(
              :active,
              FinchAPI::Sandbox::EmploymentUpdateParams::EmploymentStatus::TaggedSymbol
            )
          DECEASED =
            T.let(
              :deceased,
              FinchAPI::Sandbox::EmploymentUpdateParams::EmploymentStatus::TaggedSymbol
            )
          LEAVE =
            T.let(
              :leave,
              FinchAPI::Sandbox::EmploymentUpdateParams::EmploymentStatus::TaggedSymbol
            )
          ONBOARDING =
            T.let(
              :onboarding,
              FinchAPI::Sandbox::EmploymentUpdateParams::EmploymentStatus::TaggedSymbol
            )
          PREHIRE =
            T.let(
              :prehire,
              FinchAPI::Sandbox::EmploymentUpdateParams::EmploymentStatus::TaggedSymbol
            )
          RETIRED =
            T.let(
              :retired,
              FinchAPI::Sandbox::EmploymentUpdateParams::EmploymentStatus::TaggedSymbol
            )
          TERMINATED =
            T.let(
              :terminated,
              FinchAPI::Sandbox::EmploymentUpdateParams::EmploymentStatus::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                FinchAPI::Sandbox::EmploymentUpdateParams::EmploymentStatus::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # The FLSA status of the individual. Available options: `exempt`, `non_exempt`,
        # `unknown`.
        module FlsaStatus
          extend FinchAPI::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                FinchAPI::Sandbox::EmploymentUpdateParams::FlsaStatus
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          EXEMPT =
            T.let(
              :exempt,
              FinchAPI::Sandbox::EmploymentUpdateParams::FlsaStatus::TaggedSymbol
            )
          NON_EXEMPT =
            T.let(
              :non_exempt,
              FinchAPI::Sandbox::EmploymentUpdateParams::FlsaStatus::TaggedSymbol
            )
          UNKNOWN =
            T.let(
              :unknown,
              FinchAPI::Sandbox::EmploymentUpdateParams::FlsaStatus::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                FinchAPI::Sandbox::EmploymentUpdateParams::FlsaStatus::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class Manager < FinchAPI::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                FinchAPI::Sandbox::EmploymentUpdateParams::Manager,
                FinchAPI::Internal::AnyHash
              )
            end

          # A stable Finch `id` (UUID v4) for an individual in the company.
          sig { returns(T.nilable(String)) }
          attr_reader :id

          sig { params(id: String).void }
          attr_writer :id

          # The manager object representing the manager of the individual within the org.
          sig { params(id: String).returns(T.attached_class) }
          def self.new(
            # A stable Finch `id` (UUID v4) for an individual in the company.
            id: nil
          )
          end

          sig { override.returns({ id: String }) }
          def to_hash
          end
        end
      end
    end
  end
end
