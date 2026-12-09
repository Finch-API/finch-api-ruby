# frozen_string_literal: true

module FinchAPI
  module Resources
    class RequestForwarding
      # Some parameter documentations has been truncated, see
      # {FinchAPI::Models::RequestForwardingForwardParams} for more details.
      #
      # The Forward API allows you to make direct requests to an employment system. If
      # Finch's unified API doesn't have a data model that cleanly fits your needs, then
      # Forward allows you to push or pull data models directly against an integration's
      # API.
      #
      # @overload forward(method_:, route:, entity_ids: nil, data: nil, params: nil, request_headers: nil, request_options: {})
      #
      # @param method_ [String] Body param: The HTTP method for the forwarded request. Valid values include: `GE
      #
      # @param route [String] Body param: The URL route path for the forwarded request. This value must begin
      #
      # @param entity_ids [Array<String>] Query param: The entity IDs to specify which entities' data to access. Provide e
      #
      # @param data [String, nil] Body param: The body for the forwarded request. This value must be specified as
      #
      # @param params [Hash{Symbol=>Object, nil}, nil] Body param: The query parameters for the forwarded request. This value must be s
      #
      # @param request_headers [Hash{Symbol=>Object, nil}, nil] Body param: The HTTP headers to include on the forwarded request. This value mus
      #
      # @param request_options [FinchAPI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [FinchAPI::Models::RequestForwardingForwardResponse]
      #
      # @see FinchAPI::Models::RequestForwardingForwardParams
      def forward(params)
        query_params = [:entity_ids]
        parsed, options = FinchAPI::RequestForwardingForwardParams.dump_request(params)
        query = FinchAPI::Internal::Util.encode_query_params(parsed.slice(*query_params))
        @client.request(
          method: :post,
          path: "forward",
          query: query,
          body: parsed.except(*query_params),
          model: FinchAPI::Models::RequestForwardingForwardResponse,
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
