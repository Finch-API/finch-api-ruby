# frozen_string_literal: true

module FinchAPI
  module Models
    module HRIS
      # @see FinchAPI::Resources::HRIS::Benefits#create
      class BenefitCreateParams < FinchAPI::Internal::Type::BaseModel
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

        # @!attribute company_contribution
        #   The company match for this benefit.
        #
        #   @return [FinchAPI::Models::HRIS::BenefitCreateParams::CompanyContribution, nil]
        optional :company_contribution,
                 -> { FinchAPI::HRIS::BenefitCreateParams::CompanyContribution },
                 nil?: true

        # @!attribute description
        #   Name of the benefit as it appears in the provider and pay statements. Recommend
        #   limiting this to <30 characters due to limitations in specific providers (e.g.
        #   Justworks).
        #
        #   @return [String, nil]
        optional :description, String

        # @!attribute frequency
        #   The frequency of the benefit deduction/contribution.
        #
        #   @return [Symbol, FinchAPI::Models::HRIS::BenefitFrequency, nil]
        optional :frequency, enum: -> { FinchAPI::HRIS::BenefitFrequency }, nil?: true

        # @!attribute type
        #   Type of benefit.
        #
        #   @return [Symbol, FinchAPI::Models::HRIS::BenefitType, nil]
        optional :type, enum: -> { FinchAPI::HRIS::BenefitType }, nil?: true

        # @!method initialize(entity_ids: nil, company_contribution: nil, description: nil, frequency: nil, type: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {FinchAPI::Models::HRIS::BenefitCreateParams} for more details.
        #
        #   @param entity_ids [Array<String>] The entity IDs to specify which entities' data to access. Provide exactly one en
        #
        #   @param company_contribution [FinchAPI::Models::HRIS::BenefitCreateParams::CompanyContribution, nil] The company match for this benefit.
        #
        #   @param description [String] Name of the benefit as it appears in the provider and pay statements. Recommend
        #
        #   @param frequency [Symbol, FinchAPI::Models::HRIS::BenefitFrequency, nil] The frequency of the benefit deduction/contribution.
        #
        #   @param type [Symbol, FinchAPI::Models::HRIS::BenefitType, nil] Type of benefit.
        #
        #   @param request_options [FinchAPI::RequestOptions, Hash{Symbol=>Object}]

        class CompanyContribution < FinchAPI::Internal::Type::BaseModel
          # @!attribute type
          #   Company match type. Supported values: "match" (a formula with tiers) or
          #   "percent" (a flat percent of pay).
          #
          #   @return [Symbol, FinchAPI::Models::HRIS::BenefitCreateParams::CompanyContribution::Type]
          required :type, enum: -> { FinchAPI::HRIS::BenefitCreateParams::CompanyContribution::Type }

          # @!attribute amount
          #   Percent of pay in basis points, where 100 = 1%. Required when type=percent. Not
          #   used for type=match.
          #
          #   @return [Integer, nil]
          optional :amount, Integer

          # @!attribute tiers
          #   Required when type=match. Not used for type=percent.
          #
          #   @return [Array<FinchAPI::Models::HRIS::BenefitCreateParams::CompanyContribution::Tier>, nil]
          optional :tiers,
                   -> { FinchAPI::Internal::Type::ArrayOf[FinchAPI::HRIS::BenefitCreateParams::CompanyContribution::Tier] }

          # @!method initialize(type:, amount: nil, tiers: nil)
          #   Some parameter documentations has been truncated, see
          #   {FinchAPI::Models::HRIS::BenefitCreateParams::CompanyContribution} for more
          #   details.
          #
          #   The company match for this benefit.
          #
          #   @param type [Symbol, FinchAPI::Models::HRIS::BenefitCreateParams::CompanyContribution::Type] Company match type. Supported values: "match" (a formula with tiers) or "percent
          #
          #   @param amount [Integer] Percent of pay in basis points, where 100 = 1%. Required when type=percent. Not
          #
          #   @param tiers [Array<FinchAPI::Models::HRIS::BenefitCreateParams::CompanyContribution::Tier>] Required when type=match. Not used for type=percent.

          # Company match type. Supported values: "match" (a formula with tiers) or
          # "percent" (a flat percent of pay).
          #
          # @see FinchAPI::Models::HRIS::BenefitCreateParams::CompanyContribution#type
          module Type
            extend FinchAPI::Internal::Type::Enum

            MATCH = :match
            PERCENT = :percent

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          class Tier < FinchAPI::Internal::Type::BaseModel
            # @!attribute match
            #
            #   @return [Integer]
            required :match, Integer

            # @!attribute threshold
            #
            #   @return [Integer]
            required :threshold, Integer

            # @!method initialize(match:, threshold:)
            #   @param match [Integer]
            #   @param threshold [Integer]
          end
        end
      end
    end
  end
end
