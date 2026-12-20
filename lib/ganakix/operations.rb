# GENERATED from the Ganakix OpenAPI file, openapi.public.v1.json
# (API 0.5.0, spec 800f3d304920136e). Do not edit by hand: it is regenerated when the API changes.

# frozen_string_literal: true

module Ganakix
  # Every route of the API, one method each. Client supplies #call_api.
  class Operations
    # POST /ascendant, scope charts:read.
    def ascendant(body, request_id: nil)
      call_api("POST", "/ascendant", body: body, request_id: request_id)
    end

    # POST /ashtakavarga, scope strength:read.
    def ashtakavarga(body, request_id: nil)
      call_api("POST", "/ashtakavarga", body: body, request_id: request_id)
    end

    # POST /ashtakavarga-prastara, scope strength:read.
    def ashtakavarga_prastara(body, request_id: nil)
      call_api("POST", "/ashtakavarga-prastara", body: body, request_id: request_id)
    end

    # The year that begins at the Lichun of `lichun_year`, its pillar and the twelve animals' rows; `animal` keeps that animal's row only. POST /bazi/animal-year, scope bazi:read.
    def bazi_animal_year(body, request_id: nil)
      call_api("POST", "/bazi/animal-year", body: body, request_id: request_id)
    end

    # The pillars, stems and branches, the day master, element counts, relations and luck pillars, read on the birth's local clock in true solar time. POST /bazi/chart, scope bazi:read.
    def bazi_chart(body, request_id: nil)
      call_api("POST", "/bazi/chart", body: body, request_id: request_id)
    end

    # The day's pillar, its hours with the noble helper's marked, and tomorrow's day pillar with the chart's pillars it clashes with. POST /bazi/day, scope bazi:read.
    def bazi_day(body, request_id: nil)
      call_api("POST", "/bazi/day", body: body, request_id: request_id)
    end

    # Each side's day master and the relations between the two charts' pillars. POST /bazi/match, scope bazi:read.
    def bazi_match(body, request_id: nil)
      call_api("POST", "/bazi/match", body: body, request_id: request_id)
    end

    # The month pillars of the Chinese year that holds `at`, each with its relations to the chart. POST /bazi/months, scope bazi:read.
    def bazi_months(body, request_id: nil)
      call_api("POST", "/bazi/months", body: body, request_id: request_id)
    end

    # The year, month, day and hour pillars of the moment `at` (default the moment of the request), with their relations to the chart. POST /bazi/now, scope bazi:read.
    def bazi_now(body, request_id: nil)
      call_api("POST", "/bazi/now", body: body, request_id: request_id)
    end

    # The 24 terms whose instant falls in the civil `year` on the clock of `timezone`, in time order. POST /bazi/solar-terms, scope bazi:read.
    def bazi_solar_terms(body, request_id: nil)
      call_api("POST", "/bazi/solar-terms", body: body, request_id: request_id)
    end

    # The Chinese year that holds `at` and its pillar's relations to the chart's pillars. POST /bazi/year, scope bazi:read.
    def bazi_year(body, request_id: nil)
      call_api("POST", "/bazi/year", body: body, request_id: request_id)
    end

    # POST /birth-chart, scope charts:read.
    def birth_chart(body, request_id: nil)
      call_api("POST", "/birth-chart", body: body, request_id: request_id)
    end

    # POST /dasha, scope dasha:read.
    def dasha(body, request_id: nil)
      call_api("POST", "/dasha", body: body, request_id: request_id)
    end

    # POST /divisional-chart, scope charts:read.
    def divisional_chart(body, request_id: nil)
      call_api("POST", "/divisional-chart", body: body, request_id: request_id)
    end

    # Sect, lots, the annual profection and zodiacal releasing at `at` (each technique on request), on the whole-sign chart. POST /hellenistic/reading, scope hellenistic:read.
    def hellenistic_reading(body, request_id: nil)
      call_api("POST", "/hellenistic/reading", body: body, request_id: request_id)
    end

    # The birth's and the partner's whole-sign charts, sect and lots, side by side. POST /hellenistic/relationship, scope hellenistic:read.
    def hellenistic_relationship(body, request_id: nil)
      call_api("POST", "/hellenistic/relationship", body: body, request_id: request_id)
    end

    # POST /houses, scope charts:read.
    def houses(body, request_id: nil)
      call_api("POST", "/houses", body: body, request_id: request_id)
    end

    # The Lal Kitab chart (houses and planets). POST /lalkitab/chart, scope lalkitab:read.
    def lalkitab_chart(body, request_id: nil)
      call_api("POST", "/lalkitab/chart", body: body, request_id: request_id)
    end

    # A Lal Kitab chart from each of the nine planets placed by house. POST /lalkitab/chart-by-houses, scope lalkitab:read.
    def lalkitab_chart_by_houses(body, request_id: nil)
      call_api("POST", "/lalkitab/chart-by-houses", body: body, request_id: request_id)
    end

    # The Lal Kitab year chart (varshphal) for the year of life running on `at` (35-year cycle; Saturn at year 1). POST /lalkitab/varshphal, scope lalkitab:read.
    def lalkitab_varshphal(body, request_id: nil)
      call_api("POST", "/lalkitab/varshphal", body: body, request_id: request_id)
    end

    # Place suggestions as the user types, proxied to the private Location service. GET /location/autocomplete, scope location:read.
    def location_autocomplete(q, limit: nil, country: nil, request_id: nil)
      call_api("GET", "/location/autocomplete", query: { "q" => q, "limit" => limit, "country" => country }, request_id: request_id)
    end

    # The place an earlier answer's `id` names (`geonames:<digits>`, or the bare digits), proxied to the private Location service. GET /location/places, scope location:read.
    def location_places(place_id, request_id: nil)
      call_api("GET", "/location/places", query: { "place_id" => place_id }, request_id: request_id)
    end

    # Coordinate to the nearest settlements, proxied to the private Location service; `distanceMeters` is to each settlement's centre, not to a street address. GET /location/reverse, scope location:read.
    def location_reverse(latitude, longitude, limit: nil, radius_m: nil, request_id: nil)
      call_api("GET", "/location/reverse", query: { "latitude" => latitude, "longitude" => longitude, "limit" => limit, "radius_m" => radius_m }, request_id: request_id)
    end

    # Forward place search, proxied to the private Location service. GET /location/search, scope location:read.
    def location_search(q, limit: nil, country: nil, request_id: nil)
      call_api("GET", "/location/search", query: { "q" => q, "limit" => limit, "country" => country }, request_id: request_id)
    end

    # Coordinate to IANA zone, proxied to the private Location service. GET /location/timezone, scope location:read.
    def location_timezone(latitude, longitude, request_id: nil)
      call_api("GET", "/location/timezone", query: { "latitude" => latitude, "longitude" => longitude }, request_id: request_id)
    end

    # POST /moon-phases, scope panchanga:read.
    def moon_phases(body, request_id: nil)
      call_api("POST", "/moon-phases", body: body, request_id: request_id)
    end

    # Numerology compatibility facts of two people. POST /numerology/compatibility, scope numerology:read.
    def numerology_compatibility(body, request_id: nil)
      call_api("POST", "/numerology/compatibility", body: body, request_id: request_id)
    end

    # Core numbers (Chaldean by default, or Pythagorean). POST /numerology/core, scope numerology:read.
    def numerology_core(body, request_id: nil)
      call_api("POST", "/numerology/core", body: body, request_id: request_id)
    end

    # Personal year, month and day cycles. POST /numerology/cycles, scope numerology:read.
    def numerology_cycles(body, request_id: nil)
      call_api("POST", "/numerology/cycles", body: body, request_id: request_id)
    end

    # The number of a mobile, vehicle or house number. POST /numerology/everyday, scope numerology:read.
    def numerology_everyday(body, request_id: nil)
      call_api("POST", "/numerology/everyday", body: body, request_id: request_id)
    end

    # Numbers of other spellings of a name. POST /numerology/spellings, scope numerology:read.
    def numerology_spellings(body, request_id: nil)
      call_api("POST", "/numerology/spellings", body: body, request_id: request_id)
    end

    # One further topic's numbers, by id: birth_chart (Chaldean); life_stages, essence, name_in_depth or karmic_numbers (Pythagorean). POST /numerology/topic, scope numerology:read.
    def numerology_topic(body, request_id: nil)
      call_api("POST", "/numerology/topic", body: body, request_id: request_id)
    end

    # Tithi, vara, nakshatra, yoga and karana at one UTC instant. POST /panchanga, scope panchanga:read.
    def panchanga(body, request_id: nil)
      call_api("POST", "/panchanga", body: body, request_id: request_id)
    end

    # Sidereal (True Lahiri) ecliptic longitudes at one UTC instant, for the requested bodies or a default nine. POST /planetary-positions, scope charts:read.
    def planetary_positions(body, request_id: nil)
      call_api("POST", "/planetary-positions", body: body, request_id: request_id)
    end

    # POST /shadbala, scope strength:read.
    def shadbala(body, request_id: nil)
      call_api("POST", "/shadbala", body: body, request_id: request_id)
    end

    # The cards of a birth date, by name. POST /tarot/birth-cards, scope tarot:read.
    def tarot_birth_cards(body, request_id: nil)
      call_api("POST", "/tarot/birth-cards", body: body, request_id: request_id)
    end

    # The 78 cards: ids and names. GET /tarot/cards, scope tarot:read.
    def tarot_cards(lang: nil, request_id: nil)
      call_api("GET", "/tarot/cards", query: { "lang" => lang }, request_id: request_id)
    end

    # One card: its id and name. GET /tarot/cards/{card_id}, scope tarot:read.
    def tarot_cards_card_id(card_id, lang: nil, request_id: nil)
      call_api("GET", "/tarot/cards/{card_id}", path_params: { "card_id" => card_id }, query: { "lang" => lang }, request_id: request_id)
    end

    # A spread drawn at random: each position's card id and name, and whether it lies reversed. POST /tarot/draw, scope tarot:read.
    def tarot_draw(body, request_id: nil)
      call_api("POST", "/tarot/draw", body: body, request_id: request_id)
    end

    # The spreads: ids, and positions by number and key. GET /tarot/spreads, scope tarot:read.
    def tarot_spreads(lang: nil, request_id: nil)
      call_api("GET", "/tarot/spreads", query: { "lang" => lang }, request_id: request_id)
    end

    # The week's card for each sign, by name. GET /tarot/week-cards, scope tarot:read.
    def tarot_week_cards(date: nil, lang: nil, request_id: nil)
      call_api("GET", "/tarot/week-cards", query: { "date" => date, "lang" => lang }, request_id: request_id)
    end

    # The midpoint composite chart (Townley) and its aspects. POST /western/composite, scope western:read.
    def western_composite(body, request_id: nil)
      call_api("POST", "/western/composite", body: body, request_id: request_id)
    end

    # The chart of the midpoint in time and place (Davison) and its aspects. POST /western/davison, scope western:read.
    def western_davison(body, request_id: nil)
      call_api("POST", "/western/davison", body: body, request_id: request_id)
    end

    # The Moon, Sun, Mercury, Venus and Mars across the birth chart on one local date. POST /western/day, scope western:read.
    def western_day(body, request_id: nil)
      call_api("POST", "/western/day", body: body, request_id: request_id)
    end

    # The windows in `days` days from `start` that the electional rules mark for the matter. POST /western/good-days, scope western:read.
    def western_good_days(body, request_id: nil)
      call_api("POST", "/western/good-days", body: body, request_id: request_id)
    end

    # The horary chart for the moment and place, with the significators of the topic. POST /western/horary, scope western:read.
    def western_horary(body, request_id: nil)
      call_api("POST", "/western/horary", body: body, request_id: request_id)
    end

    # The return chart of the Moon to its natal longitude after `from`, compared with the birth chart. POST /western/lunar-return, scope western:read.
    def western_lunar_return(body, request_id: nil)
      call_api("POST", "/western/lunar-return", body: body, request_id: request_id)
    end

    # The Moon's phase, sign, void-of-course and next phases at the instant. POST /western/moon, scope western:read.
    def western_moon(body, request_id: nil)
      call_api("POST", "/western/moon", body: body, request_id: request_id)
    end

    # Planets, houses, angles, aspects, dignities and patterns of the birth chart, in the modern or the traditional layer. POST /western/natal, scope western:read.
    def western_natal(body, request_id: nil)
      call_api("POST", "/western/natal", body: body, request_id: request_id)
    end

    # The windows of the span that starts at `start`, across the birth chart. POST /western/periods, scope western:read.
    def western_periods(body, request_id: nil)
      call_api("POST", "/western/periods", body: body, request_id: request_id)
    end

    # The secondary progressed chart (Leo) for `target_date` and its aspects to the birth chart. POST /western/progressed, scope western:read.
    def western_progressed(body, request_id: nil)
      call_api("POST", "/western/progressed", body: body, request_id: request_id)
    end

    # The planets' signs and motion at the instant. POST /western/sky-now, scope western:read.
    def western_sky_now(body, request_id: nil)
      call_api("POST", "/western/sky-now", body: body, request_id: request_id)
    end

    # The year from `start`: the eclipses and retrograde periods, placed in the birth chart's houses. POST /western/sky-year, scope western:read.
    def western_sky_year(body, request_id: nil)
      call_api("POST", "/western/sky-year", body: body, request_id: request_id)
    end

    # The return chart (Morin) of the Sun to its natal longitude in `year`, compared with the birth chart. POST /western/solar-return, scope western:read.
    def western_solar_return(body, request_id: nil)
      call_api("POST", "/western/solar-return", body: body, request_id: request_id)
    end

    # Each chart's aspects to the other (Leo's aspects and orbs) and each one's bodies in the other's houses. POST /western/synastry, scope western:read.
    def western_synastry(body, request_id: nil)
      call_api("POST", "/western/synastry", body: body, request_id: request_id)
    end

    # The transit windows of 1 to 400 days from `start` to `end` across the birth chart. POST /western/transits, scope western:read.
    def western_transits(body, request_id: nil)
      call_api("POST", "/western/transits", body: body, request_id: request_id)
    end
  end
end
