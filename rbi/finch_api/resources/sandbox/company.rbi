# typed: strong

module FinchAPI
  module Resources
    class Sandbox
      class Company
        # Update a sandbox company's data
        sig do
          params(
            accounts:
              T.nilable(
                T::Array[
                  FinchAPI::Sandbox::CompanyUpdateParams::Account::OrHash
                ]
              ),
            departments:
              T.nilable(
                T::Array[
                  T.nilable(
                    FinchAPI::Sandbox::CompanyUpdateParams::Department::OrHash
                  )
                ]
              ),
            ein: T.nilable(String),
            entity:
              T.nilable(FinchAPI::Sandbox::CompanyUpdateParams::Entity::OrHash),
            legal_name: T.nilable(String),
            locations:
              T.nilable(T::Array[T.nilable(FinchAPI::Location::OrHash)]),
            primary_email: T.nilable(String),
            primary_phone_number: T.nilable(String),
            entity_ids: T::Array[String],
            request_options: FinchAPI::RequestOptions::OrHash
          ).returns(FinchAPI::Models::Sandbox::CompanyUpdateResponse)
        end
        def update(
          # Body param: An array of bank account objects associated with the payroll/HRIS
          # system.
          accounts:,
          # Body param: The array of company departments.
          departments:,
          # Body param: The employer identification number.
          ein:,
          # Body param: The entity type object.
          entity:,
          # Body param: The legal name of the company.
          legal_name:,
          # Body param
          locations:,
          # Body param: The email of the main administrator on the account.
          primary_email:,
          # Body param: The phone number of the main administrator on the account. Format:
          # E.164, with extension where applicable, e.g. `+NNNNNNNNNNN xExtension`
          primary_phone_number:,
          # Query param: The entity IDs to specify which entities' data to access. Provide
          # exactly one entity ID per request; a maximum of one is accepted. Required when
          # the connection has more than one entity — omitting it returns a `400`
          # `invalid_request_error`. Optional for single-entity connections.
          entity_ids: nil,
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
