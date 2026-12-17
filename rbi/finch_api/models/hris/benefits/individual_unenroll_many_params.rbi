# typed: strong

module FinchAPI
  module Models
    module HRIS
      module Benefits
        class IndividualUnenrollManyParams < FinchAPI::Internal::Type::BaseModel
          extend FinchAPI::Internal::Type::RequestParameters::Converter
          include FinchAPI::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                FinchAPI::HRIS::Benefits::IndividualUnenrollManyParams,
                FinchAPI::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :benefit_id

          # The entity IDs to specify which entities' data to access. Provide exactly one
          # entity ID per request; a maximum of one is accepted. Required when the
          # connection has more than one entity — omitting it returns a `400`
          # `invalid_request_error`. Optional for single-entity connections.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :entity_ids

          sig { params(entity_ids: T::Array[String]).void }
          attr_writer :entity_ids

          # Array of individual_ids to unenroll. Each unenroll takes effect right away.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :individual_ids

          sig { params(individual_ids: T::Array[String]).void }
          attr_writer :individual_ids

          # Array of individuals to unenroll, each with an optional effective date. Sending
          # the same `individual_id` twice with different dates returns 400.
          sig do
            returns(
              T.nilable(
                T::Array[
                  FinchAPI::HRIS::Benefits::IndividualUnenrollManyParams::Individual
                ]
              )
            )
          end
          attr_reader :individuals

          sig do
            params(
              individuals:
                T::Array[
                  FinchAPI::HRIS::Benefits::IndividualUnenrollManyParams::Individual::OrHash
                ]
            ).void
          end
          attr_writer :individuals

          sig do
            params(
              benefit_id: String,
              entity_ids: T::Array[String],
              individual_ids: T::Array[String],
              individuals:
                T::Array[
                  FinchAPI::HRIS::Benefits::IndividualUnenrollManyParams::Individual::OrHash
                ],
              request_options: FinchAPI::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            benefit_id:,
            # The entity IDs to specify which entities' data to access. Provide exactly one
            # entity ID per request; a maximum of one is accepted. Required when the
            # connection has more than one entity — omitting it returns a `400`
            # `invalid_request_error`. Optional for single-entity connections.
            entity_ids: nil,
            # Array of individual_ids to unenroll. Each unenroll takes effect right away.
            individual_ids: nil,
            # Array of individuals to unenroll, each with an optional effective date. Sending
            # the same `individual_id` twice with different dates returns 400.
            individuals: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                benefit_id: String,
                entity_ids: T::Array[String],
                individual_ids: T::Array[String],
                individuals:
                  T::Array[
                    FinchAPI::HRIS::Benefits::IndividualUnenrollManyParams::Individual
                  ],
                request_options: FinchAPI::RequestOptions
              }
            )
          end
          def to_hash
          end

          class Individual < FinchAPI::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  FinchAPI::HRIS::Benefits::IndividualUnenrollManyParams::Individual,
                  FinchAPI::Internal::AnyHash
                )
              end

            # Finch id of the individual to unenroll
            sig { returns(String) }
            attr_accessor :individual_id

            # The date the unenrollment will take effect. Missing, null, today or a past date
            # unenrolls right away. On automated integrations, when every individual in the
            # request shares one future date, the unenrollment is held until 00:00 UTC on that
            # date. When a request mixes due-now and future dates, or uses different future
            # dates, the future-dated individuals are unenrolled manually, as on assisted
            # integrations; sandbox integrations return 400 instead. On assisted integrations,
            # a future-dated unenrollment is worked right away, with the date entered as the
            # stop date where the provider supports one, otherwise on that date. Automated
            # integrations that process requests synchronously return 400 for a future date.
            sig { returns(T.nilable(Date)) }
            attr_accessor :effective_date

            sig do
              params(
                individual_id: String,
                effective_date: T.nilable(Date)
              ).returns(T.attached_class)
            end
            def self.new(
              # Finch id of the individual to unenroll
              individual_id:,
              # The date the unenrollment will take effect. Missing, null, today or a past date
              # unenrolls right away. On automated integrations, when every individual in the
              # request shares one future date, the unenrollment is held until 00:00 UTC on that
              # date. When a request mixes due-now and future dates, or uses different future
              # dates, the future-dated individuals are unenrolled manually, as on assisted
              # integrations; sandbox integrations return 400 instead. On assisted integrations,
              # a future-dated unenrollment is worked right away, with the date entered as the
              # stop date where the provider supports one, otherwise on that date. Automated
              # integrations that process requests synchronously return 400 for a future date.
              effective_date: nil
            )
            end

            sig do
              override.returns(
                { individual_id: String, effective_date: T.nilable(Date) }
              )
            end
            def to_hash
            end
          end
        end
      end
    end
  end
end
