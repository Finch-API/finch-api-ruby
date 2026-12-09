# typed: strong

module FinchAPI
  module Resources
    class Sandbox
      class Individual
        # Update sandbox individual
        sig do
          params(
            individual_id: String,
            entity_ids: T::Array[String],
            dob: T.nilable(String),
            emails:
              T.nilable(
                T::Array[
                  FinchAPI::Sandbox::IndividualUpdateParams::Email::OrHash
                ]
              ),
            encrypted_ssn: T.nilable(String),
            ethnicity:
              T.nilable(
                FinchAPI::Sandbox::IndividualUpdateParams::Ethnicity::OrSymbol
              ),
            first_name: T.nilable(String),
            gender:
              T.nilable(
                FinchAPI::Sandbox::IndividualUpdateParams::Gender::OrSymbol
              ),
            last_name: T.nilable(String),
            marital_status:
              T.nilable(
                FinchAPI::Sandbox::IndividualUpdateParams::MaritalStatus::OrSymbol
              ),
            middle_name: T.nilable(String),
            phone_numbers:
              T.nilable(
                T::Array[
                  T.nilable(
                    FinchAPI::Sandbox::IndividualUpdateParams::PhoneNumber::OrHash
                  )
                ]
              ),
            preferred_name: T.nilable(String),
            residence: T.nilable(FinchAPI::Location::OrHash),
            ssn: T.nilable(String),
            request_options: FinchAPI::RequestOptions::OrHash
          ).returns(FinchAPI::Models::Sandbox::IndividualUpdateResponse)
        end
        def update(
          # Path param
          individual_id,
          # Query param: The entity IDs to specify which entities' data to access. Provide
          # exactly one entity ID per request; a maximum of one is accepted. Required when
          # the connection has more than one entity — omitting it returns a `400`
          # `invalid_request_error`. Optional for single-entity connections.
          entity_ids: nil,
          # Body param
          dob: nil,
          # Body param
          emails: nil,
          # Body param: Social Security Number of the individual in **encrypted** format.
          # This field is only available with the `ssn` scope enabled and the
          # `options: { include: ['ssn'] }` param set in the body.
          encrypted_ssn: nil,
          # Body param: The EEOC-defined ethnicity of the individual.
          ethnicity: nil,
          # Body param: The legal first name of the individual.
          first_name: nil,
          # Body param: The gender of the individual.
          gender: nil,
          # Body param: The legal last name of the individual.
          last_name: nil,
          # Body param: The employee's marital status, used for beneficiary designation and
          # spousal consent workflows.
          marital_status: nil,
          # Body param: The legal middle name of the individual.
          middle_name: nil,
          # Body param
          phone_numbers: nil,
          # Body param: The preferred name of the individual.
          preferred_name: nil,
          # Body param
          residence: nil,
          # Body param: Social Security Number of the individual. This field is only
          # available with the `ssn` scope enabled and the `options: { include: ['ssn'] }`
          # param set in the body.
          # [Click here to learn more about enabling the SSN field](/developer-resources/Enable-SSN-Field).
          ssn: nil,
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
