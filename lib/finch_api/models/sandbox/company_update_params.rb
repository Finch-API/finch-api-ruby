# frozen_string_literal: true

module FinchAPI
  module Models
    module Sandbox
      # @see FinchAPI::Resources::Sandbox::Company#update
      class CompanyUpdateParams < FinchAPI::Internal::Type::BaseModel
        extend FinchAPI::Internal::Type::RequestParameters::Converter
        include FinchAPI::Internal::Type::RequestParameters

        # @!attribute accounts
        #   An array of bank account objects associated with the payroll/HRIS system.
        #
        #   @return [Array<FinchAPI::Models::Sandbox::CompanyUpdateParams::Account>, nil]
        required :accounts,
                 -> { FinchAPI::Internal::Type::ArrayOf[FinchAPI::Sandbox::CompanyUpdateParams::Account] },
                 nil?: true

        # @!attribute departments
        #   The array of company departments.
        #
        #   @return [Array<FinchAPI::Models::Sandbox::CompanyUpdateParams::Department, nil>, nil]
        required :departments,
                 -> {
                   FinchAPI::Internal::Type::ArrayOf[FinchAPI::Sandbox::CompanyUpdateParams::Department,
                                                     nil?: true]
                 },
                 nil?: true

        # @!attribute ein
        #   The employer identification number.
        #
        #   @return [String, nil]
        required :ein, String, nil?: true

        # @!attribute entity
        #   The entity type object.
        #
        #   @return [FinchAPI::Models::Sandbox::CompanyUpdateParams::Entity, nil]
        required :entity, -> { FinchAPI::Sandbox::CompanyUpdateParams::Entity }, nil?: true

        # @!attribute legal_name
        #   The legal name of the company.
        #
        #   @return [String, nil]
        required :legal_name, String, nil?: true

        # @!attribute locations
        #
        #   @return [Array<FinchAPI::Models::Location, nil>, nil]
        required :locations,
                 -> {
                   FinchAPI::Internal::Type::ArrayOf[FinchAPI::Location, nil?: true]
                 },
                 nil?: true

        # @!attribute primary_email
        #   The email of the main administrator on the account.
        #
        #   @return [String, nil]
        required :primary_email, String, nil?: true

        # @!attribute primary_phone_number
        #   The phone number of the main administrator on the account. Format: E.164, with
        #   extension where applicable, e.g. `+NNNNNNNNNNN xExtension`
        #
        #   @return [String, nil]
        required :primary_phone_number, String, nil?: true

        # @!attribute entity_ids
        #   The entity IDs to specify which entities' data to access. Provide exactly one
        #   entity ID per request; a maximum of one is accepted. Required when the
        #   connection has more than one entity — omitting it returns a `400`
        #   `invalid_request_error`. Optional for single-entity connections.
        #
        #   @return [Array<String>, nil]
        optional :entity_ids, FinchAPI::Internal::Type::ArrayOf[String]

        # @!method initialize(accounts:, departments:, ein:, entity:, legal_name:, locations:, primary_email:, primary_phone_number:, entity_ids: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {FinchAPI::Models::Sandbox::CompanyUpdateParams} for more details.
        #
        #   @param accounts [Array<FinchAPI::Models::Sandbox::CompanyUpdateParams::Account>, nil] An array of bank account objects associated with the payroll/HRIS system.
        #
        #   @param departments [Array<FinchAPI::Models::Sandbox::CompanyUpdateParams::Department, nil>, nil] The array of company departments.
        #
        #   @param ein [String, nil] The employer identification number.
        #
        #   @param entity [FinchAPI::Models::Sandbox::CompanyUpdateParams::Entity, nil] The entity type object.
        #
        #   @param legal_name [String, nil] The legal name of the company.
        #
        #   @param locations [Array<FinchAPI::Models::Location, nil>, nil]
        #
        #   @param primary_email [String, nil] The email of the main administrator on the account.
        #
        #   @param primary_phone_number [String, nil] The phone number of the main administrator on the account. Format: E.164, with e
        #
        #   @param entity_ids [Array<String>] The entity IDs to specify which entities' data to access. Provide exactly one en
        #
        #   @param request_options [FinchAPI::RequestOptions, Hash{Symbol=>Object}]

        class Account < FinchAPI::Internal::Type::BaseModel
          # @!attribute account_name
          #   The name of the bank associated in the payroll/HRIS system.
          #
          #   @return [String, nil]
          optional :account_name, String, nil?: true

          # @!attribute account_number
          #   10-12 digit number to specify the bank account
          #
          #   @return [String, nil]
          optional :account_number, String, nil?: true

          # @!attribute account_type
          #   The type of bank account.
          #
          #   @return [Symbol, FinchAPI::Models::Sandbox::CompanyUpdateParams::Account::AccountType, nil]
          optional :account_type,
                   enum: -> { FinchAPI::Sandbox::CompanyUpdateParams::Account::AccountType },
                   nil?: true

          # @!attribute institution_name
          #   Name of the banking institution.
          #
          #   @return [String, nil]
          optional :institution_name, String, nil?: true

          # @!attribute routing_number
          #   A nine-digit code that's based on the U.S. Bank location where your account was
          #   opened.
          #
          #   @return [String, nil]
          optional :routing_number, String, nil?: true

          # @!method initialize(account_name: nil, account_number: nil, account_type: nil, institution_name: nil, routing_number: nil)
          #   Some parameter documentations has been truncated, see
          #   {FinchAPI::Models::Sandbox::CompanyUpdateParams::Account} for more details.
          #
          #   @param account_name [String, nil] The name of the bank associated in the payroll/HRIS system.
          #
          #   @param account_number [String, nil] 10-12 digit number to specify the bank account
          #
          #   @param account_type [Symbol, FinchAPI::Models::Sandbox::CompanyUpdateParams::Account::AccountType, nil] The type of bank account.
          #
          #   @param institution_name [String, nil] Name of the banking institution.
          #
          #   @param routing_number [String, nil] A nine-digit code that's based on the U.S. Bank location where your account was

          # The type of bank account.
          #
          # @see FinchAPI::Models::Sandbox::CompanyUpdateParams::Account#account_type
          module AccountType
            extend FinchAPI::Internal::Type::Enum

            CHECKING = :checking
            SAVINGS = :savings

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class Department < FinchAPI::Internal::Type::BaseModel
          # @!attribute name
          #   The department name.
          #
          #   @return [String, nil]
          optional :name, String, nil?: true

          # @!attribute parent
          #   The parent department, if present.
          #
          #   @return [FinchAPI::Models::Sandbox::CompanyUpdateParams::Department::Parent, nil]
          optional :parent, -> { FinchAPI::Sandbox::CompanyUpdateParams::Department::Parent }, nil?: true

          # @!method initialize(name: nil, parent: nil)
          #   @param name [String, nil] The department name.
          #
          #   @param parent [FinchAPI::Models::Sandbox::CompanyUpdateParams::Department::Parent, nil] The parent department, if present.

          # @see FinchAPI::Models::Sandbox::CompanyUpdateParams::Department#parent
          class Parent < FinchAPI::Internal::Type::BaseModel
            # @!attribute name
            #   The parent department's name.
            #
            #   @return [String, nil]
            optional :name, String, nil?: true

            # @!method initialize(name: nil)
            #   The parent department, if present.
            #
            #   @param name [String, nil] The parent department's name.
          end
        end

        class Entity < FinchAPI::Internal::Type::BaseModel
          # @!attribute subtype
          #   The tax payer subtype of the company.
          #
          #   @return [Symbol, FinchAPI::Models::Sandbox::CompanyUpdateParams::Entity::Subtype, nil]
          optional :subtype, enum: -> { FinchAPI::Sandbox::CompanyUpdateParams::Entity::Subtype }, nil?: true

          # @!attribute type
          #   The tax payer type of the company.
          #
          #   @return [Symbol, FinchAPI::Models::Sandbox::CompanyUpdateParams::Entity::Type, nil]
          optional :type, enum: -> { FinchAPI::Sandbox::CompanyUpdateParams::Entity::Type }, nil?: true

          # @!method initialize(subtype: nil, type: nil)
          #   The entity type object.
          #
          #   @param subtype [Symbol, FinchAPI::Models::Sandbox::CompanyUpdateParams::Entity::Subtype, nil] The tax payer subtype of the company.
          #
          #   @param type [Symbol, FinchAPI::Models::Sandbox::CompanyUpdateParams::Entity::Type, nil] The tax payer type of the company.

          # The tax payer subtype of the company.
          #
          # @see FinchAPI::Models::Sandbox::CompanyUpdateParams::Entity#subtype
          module Subtype
            extend FinchAPI::Internal::Type::Enum

            S_CORPORATION = :s_corporation
            C_CORPORATION = :c_corporation
            B_CORPORATION = :b_corporation

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The tax payer type of the company.
          #
          # @see FinchAPI::Models::Sandbox::CompanyUpdateParams::Entity#type
          module Type
            extend FinchAPI::Internal::Type::Enum

            LLC = :llc
            LP = :lp
            CORPORATION = :corporation
            SOLE_PROPRIETOR = :sole_proprietor
            NON_PROFIT = :non_profit
            PARTNERSHIP = :partnership
            COOPERATIVE = :cooperative

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
