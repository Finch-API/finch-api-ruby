# typed: strong

module FinchAPI
  module Resources
    class RequestForwarding
      # The Forward API allows you to make direct requests to an employment system. If
      # Finch's unified API doesn't have a data model that cleanly fits your needs, then
      # Forward allows you to push or pull data models directly against an integration's
      # API.
      sig do
        params(
          method_: String,
          route: String,
          entity_ids: T::Array[String],
          data: T.nilable(String),
          params: T.nilable(T::Hash[Symbol, T.nilable(T.anything)]),
          request_headers: T.nilable(T::Hash[Symbol, T.nilable(T.anything)]),
          request_options: FinchAPI::RequestOptions::OrHash
        ).returns(FinchAPI::Models::RequestForwardingForwardResponse)
      end
      def forward(
        # Body param: The HTTP method for the forwarded request. Valid values include:
        # `GET` , `POST` , `PUT` , `DELETE` , and `PATCH`.
        method_:,
        # Body param: The URL route path for the forwarded request. This value must begin
        # with a forward-slash ( / ) and may only contain alphanumeric characters,
        # hyphens, and underscores.
        route:,
        # Query param: The entity IDs to specify which entities' data to access. Provide
        # exactly one entity ID per request; a maximum of one is accepted. Required when
        # the connection has more than one entity — omitting it returns a `400`
        # `invalid_request_error`. Optional for single-entity connections.
        entity_ids: nil,
        # Body param: The body for the forwarded request. This value must be specified as
        # either a string or a valid JSON object.
        data: nil,
        # Body param: The query parameters for the forwarded request. This value must be
        # specified as a valid JSON object rather than a query string.
        params: nil,
        # Body param: The HTTP headers to include on the forwarded request. This value
        # must be specified as an object of key-value pairs. Example:
        # `{"Content-Type": "application/xml", "X-API-Version": "v1" }`
        request_headers: nil,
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
