# frozen_string_literal: true

module FinchAPI
  module Resources
    class Sandbox
      class Payment
        # Some parameter documentations has been truncated, see
        # {FinchAPI::Models::Sandbox::PaymentCreateParams} for more details.
        #
        # Add a new sandbox payment
        #
        # @overload create(entity_ids: nil, end_date: nil, pay_statements: nil, start_date: nil, request_options: {})
        #
        # @param entity_ids [Array<String>] Query param: The entity IDs to specify which entities' data to access. Provide e
        #
        # @param end_date [Date] Body param
        #
        # @param pay_statements [Array<FinchAPI::Models::Sandbox::PaymentCreateParams::PayStatement>] Body param: Array of pay statements to include in the payment.
        #
        # @param start_date [Date] Body param
        #
        # @param request_options [FinchAPI::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [FinchAPI::Models::Sandbox::PaymentCreateResponse]
        #
        # @see FinchAPI::Models::Sandbox::PaymentCreateParams
        def create(params = {})
          query_params = [:entity_ids]
          parsed, options = FinchAPI::Sandbox::PaymentCreateParams.dump_request(params)
          query = FinchAPI::Internal::Util.encode_query_params(parsed.slice(*query_params))
          @client.request(
            method: :post,
            path: "sandbox/payment",
            query: query,
            body: parsed.except(*query_params),
            model: FinchAPI::Models::Sandbox::PaymentCreateResponse,
            security: {bearer_auth: true},
            options: options
          )
        end

        # @api private
        #
        # @param client [FinchAPI::Client]
        def initialize(client:)
          @client = client
        end
      end
    end
  end
end
