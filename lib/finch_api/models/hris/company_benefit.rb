# frozen_string_literal: true

module FinchAPI
  module Models
    module HRIS
      # @see FinchAPI::Resources::HRIS::Benefits#retrieve
      class CompanyBenefit < FinchAPI::Internal::Type::BaseModel
        # @!attribute benefit_id
        #   The id of the benefit.
        #
        #   @return [String]
        required :benefit_id, String

        # @!attribute description
        #
        #   @return [String, nil]
        required :description, String, nil?: true

        # @!attribute frequency
        #   The frequency of the benefit deduction/contribution.
        #
        #   @return [Symbol, FinchAPI::Models::HRIS::BenefitFrequency, nil]
        required :frequency, enum: -> { FinchAPI::HRIS::BenefitFrequency }, nil?: true

        # @!attribute type
        #   Type of benefit.
        #
        #   @return [Symbol, FinchAPI::Models::HRIS::BenefitType, nil]
        required :type, enum: -> { FinchAPI::HRIS::BenefitType }, nil?: true

        # @!attribute company_contribution
        #   The company match for this benefit.
        #
        #   @return [FinchAPI::Models::HRIS::CompanyBenefit::CompanyContribution, nil]
        optional :company_contribution, -> { FinchAPI::HRIS::CompanyBenefit::CompanyContribution }, nil?: true

        # @!method initialize(benefit_id:, description:, frequency:, type:, company_contribution: nil)
        #   @param benefit_id [String] The id of the benefit.
        #
        #   @param description [String, nil]
        #
        #   @param frequency [Symbol, FinchAPI::Models::HRIS::BenefitFrequency, nil] The frequency of the benefit deduction/contribution.
        #
        #   @param type [Symbol, FinchAPI::Models::HRIS::BenefitType, nil] Type of benefit.
        #
        #   @param company_contribution [FinchAPI::Models::HRIS::CompanyBenefit::CompanyContribution, nil] The company match for this benefit.

        # @see FinchAPI::Models::HRIS::CompanyBenefit#company_contribution
        class CompanyContribution < FinchAPI::Internal::Type::BaseModel
          # @!attribute type
          #   Company match type. Supported values: "match" (a formula with tiers) or
          #   "percent" (a flat percent of pay).
          #
          #   @return [Symbol, FinchAPI::Models::HRIS::CompanyBenefit::CompanyContribution::Type]
          required :type, enum: -> { FinchAPI::HRIS::CompanyBenefit::CompanyContribution::Type }

          # @!attribute amount
          #   Percent of pay in basis points, where 100 = 1%. Required when type=percent. Not
          #   used for type=match.
          #
          #   @return [Integer, nil]
          optional :amount, Integer

          # @!attribute tiers
          #   Required when type=match. Not used for type=percent.
          #
          #   @return [Array<FinchAPI::Models::HRIS::CompanyBenefit::CompanyContribution::Tier>, nil]
          optional :tiers,
                   -> { FinchAPI::Internal::Type::ArrayOf[FinchAPI::HRIS::CompanyBenefit::CompanyContribution::Tier] }

          # @!method initialize(type:, amount: nil, tiers: nil)
          #   Some parameter documentations has been truncated, see
          #   {FinchAPI::Models::HRIS::CompanyBenefit::CompanyContribution} for more details.
          #
          #   The company match for this benefit.
          #
          #   @param type [Symbol, FinchAPI::Models::HRIS::CompanyBenefit::CompanyContribution::Type] Company match type. Supported values: "match" (a formula with tiers) or "percent
          #
          #   @param amount [Integer] Percent of pay in basis points, where 100 = 1%. Required when type=percent. Not
          #
          #   @param tiers [Array<FinchAPI::Models::HRIS::CompanyBenefit::CompanyContribution::Tier>] Required when type=match. Not used for type=percent.

          # Company match type. Supported values: "match" (a formula with tiers) or
          # "percent" (a flat percent of pay).
          #
          # @see FinchAPI::Models::HRIS::CompanyBenefit::CompanyContribution#type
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
