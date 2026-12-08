# typed: strong

module FinchAPI
  module Resources
    class Jobs
      class Manual
        # Check the status and outcome of a job by `job_id`. This includes all deductions
        # jobs including those for both automated and assisted integrations. A successful
        # individual result may include `finch_code: pending_employer_approval` when the
        # payroll system may still require an admin to approve the deduction change. Finch
        # does not send a later confirmation. To confirm the change took effect, read the
        # enrollment back until it matches the requested change.
        sig do
          params(
            job_id: String,
            request_options: FinchAPI::RequestOptions::OrHash
          ).returns(FinchAPI::Jobs::ManualAsyncJob)
        end
        def retrieve(job_id, request_options: {})
        end

        # @api private
        sig { params(client: FinchAPI::Client).returns(T.attached_class) }
        def self.new(client:)
        end
      end
    end
  end
end
