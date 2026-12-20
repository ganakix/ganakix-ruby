# frozen_string_literal: true

# The client against a mock transport: no network, no key. `ruby -Ilib test/client_test.rb`.
require "minitest/autorun"
require "json"
require "ganakix"

class ClientTest < Minitest::Test
  KEY = "test-key-not-real"

  def mock(status, reply, seen)
    lambda do |method, url, headers, body|
      seen << { method: method, url: url, headers: headers, body: body }
      [status, { "X-Request-Id" => "req-1" }, JSON.generate(reply)]
    end
  end

  def test_posts_json_with_the_key_and_returns_the_envelope
    seen = []
    envelope = { "success" => true, "version" => "1", "request_id" => "r", "timestamp" => "t", "data" => { "tithi" => "made-up" } }
    c = Ganakix::Client.new(KEY, base_url: "https://mock.invalid/v1/", transport: mock(200, envelope, seen))
    assert_equal envelope, c.panchanga({ "datetime_utc" => "2000-01-01T00:00:00Z" }, request_id: "abc")
    s = seen[0]
    assert_equal ["POST", "https://mock.invalid/v1/panchanga"], [s[:method], s[:url]]
    assert_equal "Bearer #{KEY}", s[:headers]["authorization"]
    assert_equal "abc", s[:headers]["x-request-id"]
    assert_equal '{"datetime_utc":"2000-01-01T00:00:00Z"}', s[:body]
  end

  def test_fills_path_parameters_and_leaves_out_unset_query_values
    seen = []
    c = Ganakix::Client.new(KEY, base_url: "https://mock.invalid/v1", transport: mock(200, { "success" => true }, seen))
    c.tarot_cards_card_id("major 00/fool")
    c.location_search("made-up town", limit: 3)
    assert_equal "https://mock.invalid/v1/tarot/cards/major%2000%2Ffool", seen[0][:url]
    assert_nil seen[0][:body]
    assert_equal "https://mock.invalid/v1/location/search?q=made-up%20town&limit=3", seen[1][:url]
  end

  def test_raises_with_the_api_code_and_request_id
    seen = []
    c = Ganakix::Client.new(KEY, transport: mock(422, { "error" => { "code" => "INVALID_DATE", "message" => "bad date" } }, seen))
    e = assert_raises(Ganakix::Error) { c.birth_chart({}) }
    assert_equal [422, "INVALID_DATE", "req-1"], [e.status, e.code, e.request_id]
    refute_includes e.message, KEY
    refute_includes c.inspect, KEY
    assert seen[0][:url].start_with?("https://api.ganakix.com/v1/birth-chart")
    assert_raises(ArgumentError) { Ganakix::Client.new("") }
  end
end
