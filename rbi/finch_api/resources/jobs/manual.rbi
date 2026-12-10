# typed: strong

module FinchAPI
  module Resources
    class Jobs
      class Manual
        # Check the status and outcome of a job by `job_id`. This includes all deductions
        # jobs including those for both automated and assisted integrations. `finch_code`
        # is not only for errors. A successful individual result (`201` or `200`) may
        # include `finch_code: pending_employer_approval` when the payroll system may
        # still require an admin to approve the deduction change. The job `status` stays
        # `complete`. Finch does not send a later confirmation. To confirm the change took
        # effect, read the enrollment back until it matches the requested change.
        sig do
          params(
            job_id: String,
            entity_ids: T::Array[String],
            request_options: FinchAPI::RequestOptions::OrHash
          ).returns(FinchAPI::Jobs::ManualAsyncJob)
        end
        def retrieve(
          job_id,
          # The entity IDs to specify which entities' data to access. Provide exactly one
          # entity ID per request; a maximum of one is accepted. Required when the
          # connection has more than one entity — omitting it returns a `400`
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
