# ganakix (Ruby)

A thin client for the Ganakix astrology API: one method per route, the
standard library only (net/http, json). Ruby 3.1+.

> Preview release, version 0.1.1.

Get a free API key at https://ganakix.com. API reference: https://ganakix.com/docs/reference

## Install

From RubyGems ([ganakix](https://rubygems.org/gems/ganakix)):

```sh
gem install ganakix
```

Or in your Gemfile, then `bundle install`:

```ruby
gem "ganakix"
```

Or from GitHub, in your Gemfile:

```ruby
gem "ganakix", git: "https://github.com/ganakix/ganakix-ruby"
```

## Quickstart

```ruby
require "ganakix"

ganakix = Ganakix::Client.new(ENV.fetch("GANAKIX_API_KEY"))
begin
  reply = ganakix.panchanga({
    "datetime_utc" => "2024-06-15T04:00:00Z",
    "latitude" => 51.5074,
    "longitude" => -0.1278,
    "timezone" => "Europe/London"
  })
  p reply["data"]
rescue Ganakix::Error => e
  puts "#{e.status} #{e.code} #{e.request_id}"
end
```

POST routes take the request body as a hash; GET routes take their path and
required query parameters as arguments and the optional ones as keywords.
Every method takes `request_id:`. Options: `base_url:`, `timeout:` and
`transport:` (a lambda, for tests or another HTTP library).

## Live smoke test

One live `/birth-chart` call with a made-up chart, to check a key and a server. It needs `GANAKIX_API_KEY`; `GANAKIX_BASE_URL` is optional (the default is `https://api.ganakix.com/v1`). It prints the request id and exits 0 on success, 1 on an error reply, 2 without a key. It never prints the key.

```sh
GANAKIX_API_KEY=... ruby -Ilib smoke/smoke.rb
```

## Develop

```sh
ruby -Ilib test/client_test.rb
```
