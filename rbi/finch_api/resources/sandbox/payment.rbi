# typed: strong

module FinchAPI
  module Resources
    class Sandbox
      class Payment
        # Add a new sandbox payment
        sig do
          params(
            entity_ids: T::Array[String],
            end_date: Date,
            pay_statements:
              T::Array[
                FinchAPI::Sandbox::PaymentCreateParams::PayStatement::OrHash
              ],
            start_date: Date,
            request_options: FinchAPI::RequestOptions::OrHash
          ).returns(FinchAPI::Models::Sandbox::PaymentCreateResponse)
        end
        def create(
          # Query param: The entity IDs to specify which entities' data to access. Provide
          # exactly one entity ID per request; a maximum of one is accepted. Required when
          # the connection has more than one entity — omitting it returns a `400`
          # `invalid_request_error`. Optional for single-entity connections.
          entity_ids: nil,
          # Body param
          end_date: nil,
          # Body param: Array of pay statements to include in the payment.
          pay_statements: nil,
          # Body param
          start_date: nil,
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
