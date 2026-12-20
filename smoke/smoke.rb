# frozen_string_literal: true

# Live smoke test: one /birth-chart call. Needs GANAKIX_API_KEY;
# GANAKIX_BASE_URL is optional. Never prints the key.
#
#   ruby -Ilib smoke/smoke.rb

require "ganakix"

# A made-up chart, not a real person's birth details.
CHART = {
  "datetime_utc" => "1992-08-14T09:30:00Z",
  "latitude" => 40.7128,
  "longitude" => -74.006,
  "timezone" => "America/New_York"
}.freeze

key = ENV.fetch("GANAKIX_API_KEY", "")
if key.empty?
  warn "Set GANAKIX_API_KEY (and GANAKIX_BASE_URL for another server)."
  exit 2
end
base = ENV.fetch("GANAKIX_BASE_URL", "")
ganakix = base.empty? ? Ganakix::Client.new(key) : Ganakix::Client.new(key, base_url: base)

begin
  reply = ganakix.birth_chart(CHART)
rescue Ganakix::Error => e
  puts "failed: status=#{e.status} code=#{e.code} request_id=#{e.request_id}"
  exit 1
rescue StandardError => e
  puts "failed: #{e.class}: #{e.message}"
  exit 1
end

data = reply["data"]
unless reply["success"] == true && !data.nil?
  puts "failed: the reply has no data"
  exit 1
end
fields = data.is_a?(Hash) ? data.size : 0
puts "ok: request_id=#{reply["request_id"]} version=#{reply["version"]} data fields=#{fields}"
