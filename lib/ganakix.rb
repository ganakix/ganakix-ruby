# frozen_string_literal: true

require "json"
require "net/http"
require "uri"
require_relative "ganakix/operations"

# A thin client for the Ganakix astrology API: one method per route, the
# standard library only.
module Ganakix
  DEFAULT_BASE_URL = "https://api.ganakix.com/v1"
  VERSION = "0.1.0"

  # A reply that is not a success: the HTTP status, and the API's error code
  # and message when it sent them.
  class Error < StandardError
    attr_reader :status, :code, :request_id, :body

    def initialize(status, body, request_id)
      err = body.is_a?(Hash) && body["error"].is_a?(Hash) ? body["error"] : {}
      @status = status
      @code = err["code"]
      @request_id = request_id
      @body = body
      super("#{status}#{" #{@code}" if @code}#{": #{err["message"]}" if err["message"]}")
    end
  end

  # The client. The HTTP call behind every method puts the key in the
  # Authorization header, sends and reads JSON, and raises Ganakix::Error
  # for any reply that is not a success. No retry, no cache. Pass your own
  # transport (a lambda) for tests or another HTTP library.
  #
  #   ganakix = Ganakix::Client.new(ENV.fetch("GANAKIX_API_KEY"))
  #   reply = ganakix.panchanga({ "datetime_utc" => "...", "latitude" => 0, "longitude" => 0 })
  class Client < Operations
    # transport: ->(method, url, headers, body) { [status, headers, body_text] }
    def initialize(api_key, base_url: DEFAULT_BASE_URL, timeout: 30, transport: nil)
      raise ArgumentError, "api_key is required" if api_key.nil? || api_key.empty?

      super()
      @api_key = api_key
      @base_url = base_url
      @timeout = timeout
      @transport = transport || method(:net_http)
    end

    # Never shows the key.
    def inspect
      "#<Ganakix::Client #{@base_url}>"
    end
    alias to_s inspect

    def self.build_url(base_url, path, path_params = {}, query = {})
      filled = path.gsub(/\{(\w+)\}/) do
        value = path_params[Regexp.last_match(1)].to_s
        raise ArgumentError, "missing path parameter #{Regexp.last_match(1)}" if value.empty?

        URI.encode_uri_component(value)
      end
      pairs = query.reject { |_, v| v.nil? }.map { |k, v| "#{URI.encode_uri_component(k)}=#{URI.encode_uri_component(v.to_s)}" }
      base_url.sub(%r{/+\z}, "") + filled + (pairs.empty? ? "" : "?#{pairs.join("&")}")
    end

    private

    def call_api(method, path, path_params: {}, query: {}, body: nil, request_id: nil)
      headers = {
        "authorization" => "Bearer #{@api_key}",
        "accept" => "application/json",
        "user-agent" => "ganakix-ruby/#{VERSION}"
      }
      json = nil
      unless body.nil?
        headers["content-type"] = "application/json"
        json = JSON.generate(body)
      end
      headers["x-request-id"] = request_id if request_id
      status, res_headers, raw = @transport.call(method, self.class.build_url(@base_url, path, path_params, query), headers, json)
      parsed = begin
        raw.nil? || raw.empty? ? nil : JSON.parse(raw)
      rescue JSON::ParserError
        raw
      end
      unless (200..299).cover?(status)
        rid = res_headers.find { |k, _| k.to_s.downcase == "x-request-id" }&.last
        raise Error.new(status, parsed, rid)
      end
      parsed
    end

    def net_http(method, url, headers, body)
      uri = URI(url)
      req = Net::HTTPGenericRequest.new(method, !body.nil?, true, uri.request_uri, headers)
      req.body = body if body
      Net::HTTP.start(uri.host, uri.port, use_ssl: uri.scheme == "https", read_timeout: @timeout, open_timeout: @timeout) do |http|
        res = http.request(req)
        [res.code.to_i, res.each_header.to_h, res.body.to_s]
      end
    end
  end
end
