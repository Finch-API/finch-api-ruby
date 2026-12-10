# frozen_string_literal: true

module FinchAPI
  module Resources
    class Jobs
      class Manual
        # Some parameter documentations has been truncated, see
        # {FinchAPI::Models::Jobs::ManualRetrieveParams} for more details.
        #
        # Check the status and outcome of a job by `job_id`. This includes all deductions
        # jobs including those for both automated and assisted integrations. `finch_code`
        # is not only for errors. A successful individual result (`201` or `200`) may
        # include `finch_code: pending_employer_approval` when the payroll system may
        # still require an admin to approve the deduction change. The job `status` stays
        # `complete`. Finch does not send a later confirmation. To confirm the change took
        # effect, read the enrollment back until it matches the requested change.
        #
        # @overload retrieve(job_id, entity_ids: nil, request_options: {})
        #
        # @param job_id [String]
        #
        # @param entity_ids [Array<String>] The entity IDs to specify which entities' data to access. Provide exactly one en
        #
        # @param request_options [FinchAPI::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [FinchAPI::Models::Jobs::ManualAsyncJob]
        #
        # @see FinchAPI::Models::Jobs::ManualRetrieveParams
        def retrieve(job_id, params = {})
          parsed, options = FinchAPI::Jobs::ManualRetrieveParams.dump_request(params)
          query = FinchAPI::Internal::Util.encode_query_params(parsed)
          @client.request(
            method: :get,
            path: ["jobs/manual/%1$s", job_id],
            query: query,
            model: FinchAPI::Jobs::ManualAsyncJob,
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
