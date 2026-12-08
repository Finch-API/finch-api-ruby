# frozen_string_literal: true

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
        #
        # @overload retrieve(job_id, request_options: {})
        #
        # @param job_id [String]
        # @param request_options [FinchAPI::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [FinchAPI::Models::Jobs::ManualAsyncJob]
        #
        # @see FinchAPI::Models::Jobs::ManualRetrieveParams
        def retrieve(job_id, params = {})
          @client.request(
            method: :get,
            path: ["jobs/manual/%1$s", job_id],
            model: FinchAPI::Jobs::ManualAsyncJob,
            security: {bearer_auth: true},
            options: params[:request_options]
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
