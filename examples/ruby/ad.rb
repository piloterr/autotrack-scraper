# AutoTrack Ad API – Ruby example (stdlib only)
# Usage: PILOTERR_API_KEY=your-key ruby ad.rb
require "json"
require "net/http"
require "uri"

uri = URI("https://api.piloterr.com/v2/autotrack/ad")
uri.query = URI.encode_www_form('query' => 'https://www.autotrack.nl/a/volkswagen-polo-1-2-easyline-benzine-blauw-cat_ma74gr100099ge175va3919mt271tr480900-d041bdc1-f5e9-4c14-8c28-a6d96278f9de')

request = Net::HTTP::Get.new(uri)
request["x-api-key"] = ENV.fetch("PILOTERR_API_KEY")

response = Net::HTTP.start(uri.host, uri.port, use_ssl: true, read_timeout: 120) do |http|
  http.request(request)
end

abort "Piloterr error #{response.code}: #{response.body}" unless response.is_a?(Net::HTTPSuccess)

puts JSON.pretty_generate(JSON.parse(response.body))
