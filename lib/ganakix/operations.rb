# GENERATED from the Ganakix OpenAPI file, openapi.public.v1.json
# (API 0.6.0, spec fe6c875212091c5b). Do not edit by hand: it is regenerated when the API changes.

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

    # The lunar New Year that falls in the civil `year`, and each lunar month that holds a day of it: its lunar year's stem and branch, its number, whether it is a leap month, its first day (China Standard Time) and its length in days. POST /bazi/lunar-calendar, scope bazi:read.
    def bazi_lunar_calendar(body, request_id: nil)
      call_api("POST", "/bazi/lunar-calendar", body: body, request_id: request_id)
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

    # Each house's strength in virupas and rupas, by its method; `notes` are codes. POST /bhava-bala, scope strength:read.
    def bhava_bala(body, request_id: nil)
      call_api("POST", "/bhava-bala", body: body, request_id: request_id)
    end

    # The twelve bhavas by Sripati's midpoints, each with its sign and the grahas it holds. POST /bhava-chalit, scope charts:read.
    def bhava_chalit(body, request_id: nil)
      call_api("POST", "/bhava-chalit", body: body, request_id: request_id)
    end

    # Each house's span, its sign and occupants, and the grahas that sit in another house by the Chalit. POST /bhava-spans, scope charts:read.
    def bhava_spans(body, request_id: nil)
      call_api("POST", "/bhava-spans", body: body, request_id: request_id)
    end

    # POST /birth-chart, scope charts:read.
    def birth_chart(body, request_id: nil)
      call_api("POST", "/birth-chart", body: body, request_id: request_id)
    end

    # The routes of this version with their methods and credit prices. GET /catalog, scope meta:read.
    def catalog(request_id: nil)
      call_api("GET", "/catalog", request_id: request_id)
    end

    # For each sign, its Argala lines and whether a reverse Argala applies; and the Pachakadi roles, by their ids. POST /chart-overlays, scope charts:read.
    def chart_overlays(body, request_id: nil)
      call_api("POST", "/chart-overlays", body: body, request_id: request_id)
    end

    # The eight kootas of two births, each with its score and the total out of 36, read from both Moons. POST /compatibility, scope compatibility:read.
    def compatibility(body, request_id: nil)
      call_api("POST", "/compatibility", body: body, request_id: request_id)
    end

    # POST /dasha, scope dasha:read.
    def dasha(body, request_id: nil)
      call_api("POST", "/dasha", body: body, request_id: request_id)
    end

    # The Mahadashas of the dasha named by `system`, from birth: lord or sign, years, start and end; `applies` is false where the system's own condition is not met. POST /dasha-system, scope dasha:read.
    def dasha_system(body, request_id: nil)
      call_api("POST", "/dasha-system", body: body, request_id: request_id)
    end

    # Each day from `from` for `days` days at the place, read for each birth. POST /day-range, scope panchanga:read.
    def day_range(body, request_id: nil)
      call_api("POST", "/day-range", body: body, request_id: request_id)
    end

    # Each period of `date` (today without one) at the place, with its start and end on the place's clock. POST /day-timings, scope panchanga:read.
    def day_timings(body, request_id: nil)
      call_api("POST", "/day-timings", body: body, request_id: request_id)
    end

    # The moments in `days` days from `from` when `graha` reaches `degree`, on the reader's clock. POST /degree-search, scope transit:read.
    def degree_search(body, request_id: nil)
      call_api("POST", "/degree-search", body: body, request_id: request_id)
    end

    # POST /divisional-chart, scope charts:read.
    def divisional_chart(body, request_id: nil)
      call_api("POST", "/divisional-chart", body: body, request_id: request_id)
    end

    # The next or previous eclipse, or every eclipse within a window, with its type, its greatest instant and its magnitudes. POST /eclipses, scope panchanga:read.
    def eclipses(body, request_id: nil)
      call_api("POST", "/eclipses", body: body, request_id: request_id)
    end

    # Store one rating of a route, with optional text, for the key's account. POST /feedback, scope meta:read.
    def feedback(body, request_id: nil)
      call_api("POST", "/feedback", body: body, request_id: request_id)
    end

    # The Lagna and the nine grahas in each of the finer vargas, by sign. POST /fine-vargas, scope charts:read.
    def fine_vargas(body, request_id: nil)
      call_api("POST", "/fine-vargas", body: body, request_id: request_id)
    end

    # The Ghatak table row for the natal Moon sign, and the favourable signs with their lords and days. POST /ghatak-favorable, scope charts:read.
    def ghatak_favorable(body, request_id: nil)
      call_api("POST", "/ghatak-favorable", body: body, request_id: request_id)
    end

    # Each requested Lot's longitude and sign under the ruleset, reversed by sect where the ruleset says so. POST /hellenistic/lots/calculate, scope hellenistic:read.
    def hellenistic_lots_calculate(body, request_id: nil)
      call_api("POST", "/hellenistic/lots/calculate", body: body, request_id: request_id)
    end

    # The profected sign and its lord, the lord of the year, for the year of life the target instant falls in. POST /hellenistic/profections/annual, scope hellenistic:read.
    def hellenistic_profections_annual(body, request_id: nil)
      call_api("POST", "/hellenistic/profections/annual", body: body, request_id: request_id)
    end

    # One profected sign and lord of the year per year of life, from `start_age` to `end_age`. POST /hellenistic/profections/timeline, scope hellenistic:read.
    def hellenistic_profections_timeline(body, request_id: nil)
      call_api("POST", "/hellenistic/profections/timeline", body: body, request_id: request_id)
    end

    # Sect, lots, the annual profection and zodiacal releasing at `at` (each technique on request), on the whole-sign chart. POST /hellenistic/reading, scope hellenistic:read.
    def hellenistic_reading(body, request_id: nil)
      call_api("POST", "/hellenistic/reading", body: body, request_id: request_id)
    end

    # The birth's and the partner's whole-sign charts, sect and lots, side by side. POST /hellenistic/relationship, scope hellenistic:read.
    def hellenistic_relationship(body, request_id: nil)
      call_api("POST", "/hellenistic/relationship", body: body, request_id: request_id)
    end

    # Each ruleset id the Hellenistic routes take, shipped, reserved or rejected. GET /hellenistic/rulesets, scope hellenistic:read.
    def hellenistic_rulesets(request_id: nil)
      call_api("GET", "/hellenistic/rulesets", request_id: request_id)
    end

    # The chart's sect and the sect light. POST /hellenistic/sect, scope hellenistic:read.
    def hellenistic_sect(body, request_id: nil)
      call_api("POST", "/hellenistic/sect", body: body, request_id: request_id)
    end

    # The period at each level, down to `through_level`, that the target instant falls in, released from the Lot asked. POST /hellenistic/zodiacal-releasing/active, scope hellenistic:read.
    def hellenistic_zodiacal_releasing_active(body, request_id: nil)
      call_api("POST", "/hellenistic/zodiacal-releasing/active", body: body, request_id: request_id)
    end

    # The periods down to `through_level` from `start_days` to `end_days` after birth, released from the Lot asked, at most `max_periods` of them. POST /hellenistic/zodiacal-releasing/timeline, scope hellenistic:read.
    def hellenistic_zodiacal_releasing_timeline(body, request_id: nil)
      call_api("POST", "/hellenistic/zodiacal-releasing/timeline", body: body, request_id: request_id)
    end

    # The KP horary (prashna) chart for a number from the querent, cast for the moment and place asked. POST /horary, scope kp:read.
    def horary(body, request_id: nil)
      call_api("POST", "/horary", body: body, request_id: request_id)
    end

    # POST /houses, scope charts:read.
    def houses(body, request_id: nil)
      call_api("POST", "/houses", body: body, request_id: request_id)
    end

    # The Indu Lagna's sign and lord, with the Lagna's and the Moon's signs and the ninth signs it is counted from. POST /indu-lagna, scope charts:read.
    def indu_lagna(body, request_id: nil)
      call_api("POST", "/indu-lagna", body: body, request_id: request_id)
    end

    # The Karakamsha and the twelfth from it, and the graha the Ishta devata is read from, by their ids. POST /ishta-devata, scope jaimini:read.
    def ishta_devata(body, request_id: nil)
      call_api("POST", "/ishta-devata", body: body, request_id: request_id)
    end

    # Each graha's Ishta and Kashta phala in virupas, from its exaltation and Chesta rays. POST /ishta-kashta, scope strength:read.
    def ishta_kashta(body, request_id: nil)
      call_api("POST", "/ishta-kashta", body: body, request_id: request_id)
    end

    # The Varnada Lagna, each graha's pada and the Pranapada; the Pranapada is null when `birth_time_exact` is false. POST /jaimini-points, scope jaimini:read.
    def jaimini_points(body, request_id: nil)
      call_api("POST", "/jaimini-points", body: body, request_id: request_id)
    end

    # `present`, the rule it was read by, the direction, and Rahu's and Ketu's signs. POST /kaal-sarp, scope yoga:read.
    def kaal_sarp(body, request_id: nil)
      call_api("POST", "/kaal-sarp", body: body, request_id: request_id)
    end

    # The chakra's places and the grahas in each on `date`, against the birth chart. POST /kalanala, scope charts:read.
    def kalanala(body, request_id: nil)
      call_api("POST", "/kalanala", body: body, request_id: request_id)
    end

    # The Krishnamurti Paddhati chart of a birth: the cusps and planets with their star and sub lords. POST /kp, scope kp:read.
    def kp(body, request_id: nil)
      call_api("POST", "/kp", body: body, request_id: request_id)
    end

    # The KP Vimshottari periods of a birth, from the Moon's position in the KP frame. POST /kp-dasha, scope kp:read.
    def kp_dasha(body, request_id: nil)
      call_api("POST", "/kp-dasha", body: body, request_id: request_id)
    end

    # The ruling planets at the moment (now without one), by their ids. POST /kp-moment, scope kp:read.
    def kp_moment(body, request_id: nil)
      call_api("POST", "/kp-moment", body: body, request_id: request_id)
    end

    # The houses Rahu and Ketu signify by KP rules: their own placement, their star lord, their sign lord and the planets they conjoin or are aspected by. POST /kp-node-signification, scope kp:read.
    def kp_node_signification(body, request_id: nil)
      call_api("POST", "/kp-node-signification", body: body, request_id: request_id)
    end

    # For each sidereal longitude, its sign lord, star lord, sub lord and sub-sub lord. POST /kp-position, scope kp:read.
    def kp_position(body, request_id: nil)
      call_api("POST", "/kp-position", body: body, request_id: request_id)
    end

    # Each requested body's sidereal longitude at one instant with its KP sign, star, sub and sub-sub lords. POST /kp-transit, scope kp:read.
    def kp_transit(body, request_id: nil)
      call_api("POST", "/kp-transit", body: body, request_id: request_id)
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

    # Each pair of grahas' relation, by their ids. POST /maitri-table, scope charts:read.
    def maitri_table(body, request_id: nil)
      call_api("POST", "/maitri-table", body: body, request_id: request_id)
    end

    # Whether Mars forms Mangal dosha in one chart, and the cancellation rules the chosen profile applies. POST /manglik, scope compatibility:read.
    def manglik(body, request_id: nil)
      call_api("POST", "/manglik", body: body, request_id: request_id)
    end

    # POST /moon-phases, scope panchanga:read.
    def moon_phases(body, request_id: nil)
      call_api("POST", "/moon-phases", body: body, request_id: request_id)
    end

    # The Koota facts that two Moon signs alone give. POST /moon-sign-matching, scope compatibility:read.
    def moon_sign_matching(body, request_id: nil)
      call_api("POST", "/moon-sign-matching", body: body, request_id: request_id)
    end

    # Rahu kalam, yamaganda, gulika kalam, abhijit, brahma, vijaya and nishita kala for the civil day of the instant at the place. POST /muhurta, scope muhurta:read.
    def muhurta(body, request_id: nil)
      call_api("POST", "/muhurta", body: body, request_id: request_id)
    end

    # The dates in the next `days` days on which `act` is classically allowed at the place. POST /muhurta-act-dates, scope muhurta:read.
    def muhurta_act_dates(body, request_id: nil)
      call_api("POST", "/muhurta-act-dates", body: body, request_id: request_id)
    end

    # The dates and windows for `activity` from `from`, checked against the people the occasion names (bride and groom, householder, traveller or child). POST /muhurta-dates, scope muhurta:read.
    def muhurta_dates(body, request_id: nil)
      call_api("POST", "/muhurta-dates", body: body, request_id: request_id)
    end

    # Each occurrence of the named muhurta from the instant onward, within the window, at the place. POST /muhurta-search, scope muhurta:read.
    def muhurta_search(body, request_id: nil)
      call_api("POST", "/muhurta-search", body: body, request_id: request_id)
    end

    # The chart's grahas by nakshatra, by their ids. POST /nakshatra-matrix, scope charts:read.
    def nakshatra_matrix(body, request_id: nil)
      call_api("POST", "/nakshatra-matrix", body: body, request_id: request_id)
    end

    # The Koota facts that the nakshatra padas of two names' first sounds give. POST /name-matching, scope compatibility:read.
    def name_matching(body, request_id: nil)
      call_api("POST", "/name-matching", body: body, request_id: request_id)
    end

    # Exactly one of: the one sound it opens with, the sounds the table leaves open, or none. POST /name-read, scope compatibility:read.
    def name_read(body, request_id: nil)
      call_api("POST", "/name-read", body: body, request_id: request_id)
    end

    # The name sounds of the avakahada table, each with its nakshatra pada and sign. POST /name-sounds, scope compatibility:read.
    def name_sounds(body, request_id: nil)
      call_api("POST", "/name-sounds", body: body, request_id: request_id)
    end

    # The nine taras counted from the Moon's nakshatra, with the nakshatras in each, by their ids. POST /navatara, scope charts:read.
    def navatara(body, request_id: nil)
      call_api("POST", "/navatara", body: body, request_id: request_id)
    end

    # From `from` (today without one): the coming phases and the next eclipse visible at the place. POST /next-sky-events, scope panchanga:read.
    def next_sky_events(body, request_id: nil)
      call_api("POST", "/next-sky-events", body: body, request_id: request_id)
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

    # Each check's convention, whether it is present and, for the Pitra dosha, its level. POST /other-afflictions, scope yoga:read.
    def other_afflictions(body, request_id: nil)
      call_api("POST", "/other-afflictions", body: body, request_id: request_id)
    end

    # Tithi, vara, nakshatra, yoga and karana at one UTC instant. POST /panchanga, scope panchanga:read.
    def panchanga(body, request_id: nil)
      call_api("POST", "/panchanga", body: body, request_id: request_id)
    end

    # The current tithi, vara, nakshatra, yoga and karana at the instant, and each change of them within the window, at the place. POST /panchanga-transitions, scope panchanga:read.
    def panchanga_transitions(body, request_id: nil)
      call_api("POST", "/panchanga-transitions", body: body, request_id: request_id)
    end

    # The sign ingresses, retrograde and direct stations and conjunctions of one body within the window after the instant. POST /planetary-events, scope transit:read.
    def planetary_events(body, request_id: nil)
      call_api("POST", "/planetary-events", body: body, request_id: request_id)
    end

    # Sidereal (True Lahiri) ecliptic longitudes at one UTC instant, for the requested bodies or a default nine. POST /planetary-positions, scope charts:read.
    def planetary_positions(body, request_id: nil)
      call_api("POST", "/planetary-positions", body: body, request_id: request_id)
    end

    # The chart cast at `asked_at` at the place, and for the question's kind each verse's conditions, formed or not; never added up into a verdict. POST /prashna, scope charts:read.
    def prashna(body, request_id: nil)
      call_api("POST", "/prashna", body: body, request_id: request_id)
    end

    # The day in each regional calendar at the moment (now without one). POST /regional-calendars, scope panchanga:read.
    def regional_calendars(body, request_id: nil)
      call_api("POST", "/regional-calendars", body: body, request_id: request_id)
    end

    # The next occurrence of each requested event kind after the instant, at the place, within the search window; an event that does not occur in the window says why. POST /rise-set, scope panchanga:read.
    def rise_set(body, request_id: nil)
      call_api("POST", "/rise-set", body: body, request_id: request_id)
    end

    # Whether Saturn, at the instant asked, is in sade sati from the natal Moon: the phase, the natal Moon sign and Saturn's house from the Moon. POST /sade-sati, scope transit:read.
    def sade_sati(body, request_id: nil)
      call_api("POST", "/sade-sati", body: body, request_id: request_id)
    end

    # The Sarvatobhadra chakra rulesets. GET /sarvatobhadra/rulesets, scope sarvatobhadra:read.
    def sarvatobhadra_rulesets(request_id: nil)
      call_api("GET", "/sarvatobhadra/rulesets", request_id: request_id)
    end

    # Saturn's house from the natal Moon at the instant asked, and whether that is ashtama, kantaka or ardhashtama shani. POST /saturn-transits, scope transit:read.
    def saturn_transits(body, request_id: nil)
      call_api("POST", "/saturn-transits", body: body, request_id: request_id)
    end

    # POST /shadbala, scope strength:read.
    def shadbala(body, request_id: nil)
      call_api("POST", "/shadbala", body: body, request_id: request_id)
    end

    # The Sun's sidereal sign as the solar month, the sankrantis within the window, the ayana and the ritu. POST /solar-calendar, scope panchanga:read.
    def solar_calendar(body, request_id: nil)
      call_api("POST", "/solar-calendar", body: body, request_id: request_id)
    end

    # The calling key's prefix, plan, daily and monthly quotas, per-minute rate and burst. GET /status, scope meta:read.
    def status(request_id: nil)
      call_api("GET", "/status", request_id: request_id)
    end

    # The running Tajika month and day: each with its starts and ends on the birthplace's clock. POST /tajika-month-day, scope charts:read.
    def tajika_month_day(body, request_id: nil)
      call_api("POST", "/tajika-month-day", body: body, request_id: request_id)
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

    # One card for a date (today, UTC, when none is sent), fixed by the date and, when sent, the developer's seed: the same date and seed give the same card to anyone. POST /tarot/daily, scope tarot:read.
    def tarot_daily(body, request_id: nil)
      call_api("POST", "/tarot/daily", body: body, request_id: request_id)
    end

    # A spread drawn at random: each position's card id and name, and whether it lies reversed. POST /tarot/draw, scope tarot:read.
    def tarot_draw(body, request_id: nil)
      call_api("POST", "/tarot/draw", body: body, request_id: request_id)
    end

    # count cards dealt from the 78 in order, each with whether it lies reversed. POST /tarot/shuffle, scope tarot:read.
    def tarot_shuffle(body, request_id: nil)
      call_api("POST", "/tarot/shuffle", body: body, request_id: request_id)
    end

    # The spreads: ids, and positions by number and key. GET /tarot/spreads, scope tarot:read.
    def tarot_spreads(lang: nil, request_id: nil)
      call_api("GET", "/tarot/spreads", query: { "lang" => lang }, request_id: request_id)
    end

    # The week's card for each sign, by name. GET /tarot/week-cards, scope tarot:read.
    def tarot_week_cards(date: nil, lang: nil, request_id: nil)
      call_api("GET", "/tarot/week-cards", query: { "date" => date, "lang" => lang }, request_id: request_id)
    end

    # Each of the ten Poruthams for the bride and the groom, from their Moon nakshatras. POST /ten-poruthams, scope compatibility:read.
    def ten_poruthams(body, request_id: nil)
      call_api("POST", "/ten-poruthams", body: body, request_id: request_id)
    end

    # The day the thousandth Moon since birth is reached, on the place's clock. POST /thousand-moons, scope panchanga:read.
    def thousand_moons(body, request_id: nil)
      call_api("POST", "/thousand-moons", body: body, request_id: request_id)
    end

    # The moment the Sun and Moon return to the birth tithi in `target_year` (the year running now without one), and its chart. POST /tithi-pravesha, scope charts:read.
    def tithi_pravesha(body, request_id: nil)
      call_api("POST", "/tithi-pravesha", body: body, request_id: request_id)
    end

    # The transiting planets at one instant, each with the house it occupies counted from the natal reference (the Moon by default) and its vedha. POST /transit, scope transit:read.
    def transit(body, request_id: nil)
      call_api("POST", "/transit", body: body, request_id: request_id)
    end

    # Each change from `start` for `days` days, on the reader's clock, against the birth chart. POST /transit-calendar, scope transit:read.
    def transit_calendar(body, request_id: nil)
      call_api("POST", "/transit-calendar", body: body, request_id: request_id)
    end

    # The events of one planet's transit within a window, each with the sign entered, its house from the natal reference and the vedha that obstructs it. POST /transit-events, scope transit:read.
    def transit_events(body, request_id: nil)
      call_api("POST", "/transit-events", body: body, request_id: request_id)
    end

    # Gulika's and Mandi's longitudes and signs, and whether the birth is by day. POST /upagraha, scope charts:read.
    def upagraha(body, request_id: nil)
      call_api("POST", "/upagraha", body: body, request_id: request_id)
    end

    # The solar return of `target_year` (the year running now without one): its chart, Muntha and year lord; `matter_house` asks one life area. POST /varshaphala, scope charts:read.
    def varshaphala(body, request_id: nil)
      call_api("POST", "/varshaphala", body: body, request_id: request_id)
    end

    # The Vastu marma rulesets. GET /vastu/marma/rulesets, scope vastu:read.
    def vastu_marma_rulesets(request_id: nil)
      call_api("GET", "/vastu/marma/rulesets", request_id: request_id)
    end

    # The Vastu rulesets. GET /vastu/rulesets, scope vastu:read.
    def vastu_rulesets(request_id: nil)
      call_api("GET", "/vastu/rulesets", request_id: request_id)
    end

    # Each graha's strength out of 20 in each scheme; `notes` are codes. POST /vimsopaka, scope strength:read.
    def vimsopaka(body, request_id: nil)
      call_api("POST", "/vimsopaka", body: body, request_id: request_id)
    end

    # The six special nakshatras from the birth star with the grahas in each at noon on `date`, and the birth grahas in a pushkara degree. POST /vital-stars, scope charts:read.
    def vital_stars(body, request_id: nil)
      call_api("POST", "/vital-stars", body: body, request_id: request_id)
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

    # The birth chart, or a solar or lunar return, in the sidereal zodiac (Fagan-Bradley); `chart` picks `natal` (the default), `solar_return` (with `year`) or `lunar_return` (with `from` and `from_timezone`). POST /western/sidereal, scope western:read.
    def western_sidereal(body, request_id: nil)
      call_api("POST", "/western/sidereal", body: body, request_id: request_id)
    end

    # Each sign's element, modality and traditional ruler, and the angle between the two signs (the same sign, sextile, square, trine, opposition or disjunct), in the tropical zodiac. POST /western/sign-pair, scope western:read.
    def western_sign_pair(body, request_id: nil)
      call_api("POST", "/western/sign-pair", body: body, request_id: request_id)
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

    # The tropical sign the Sun stands in at `datetime_utc`, with the sign's element, modality and traditional ruler, the Sun's longitude, and the exact UTC instants of the Sun's ingress into this sign and into the next one (for a birth on a cusp day). POST /western/sun-sign, scope western:read.
    def western_sun_sign(body, request_id: nil)
      call_api("POST", "/western/sun-sign", body: body, request_id: request_id)
    end

    # Each chart's aspects to the other (Leo's aspects and orbs) and each one's bodies in the other's houses. POST /western/synastry, scope western:read.
    def western_synastry(body, request_id: nil)
      call_api("POST", "/western/synastry", body: body, request_id: request_id)
    end

    # The transit windows of 1 to 400 days from `start` to `end` across the birth chart. POST /western/transits, scope western:read.
    def western_transits(body, request_id: nil)
      call_api("POST", "/western/transits", body: body, request_id: request_id)
    end

    # The yogas the engine evaluates for a birth chart. POST /yogas, scope yoga:read.
    def yogas(body, request_id: nil)
      call_api("POST", "/yogas", body: body, request_id: request_id)
    end

    # The eight Yoginis' Mahadashas from birth: Yogini, lord, years, start and end, and the balance at birth. POST /yogini-dasha, scope dasha:read.
    def yogini_dasha(body, request_id: nil)
      call_api("POST", "/yogini-dasha", body: body, request_id: request_id)
    end
  end
end
