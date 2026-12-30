# Quoka Ad API – Ruby example (stdlib only)
# Usage: PILOTERR_API_KEY=your-key ruby ad.rb
require "json"
require "net/http"
require "uri"

uri = URI("https://api.piloterr.com/v2/quoka/ad")
uri.query = URI.encode_www_form('query' => 'https://www.quoka.de/anzeigen/sport-wellness/sport-fitness/wassersport/boote/motorboote/anzeige/motorboot-sloep-schaluppe-konsolenboot-mit-15-ps-motor/74e9d4633d127374ee10f5dd5e63g630.html')

request = Net::HTTP::Get.new(uri)
request["x-api-key"] = ENV.fetch("PILOTERR_API_KEY")

response = Net::HTTP.start(uri.host, uri.port, use_ssl: true, read_timeout: 120) do |http|
  http.request(request)
end

abort "Piloterr error #{response.code}: #{response.body}" unless response.is_a?(Net::HTTPSuccess)

puts JSON.pretty_generate(JSON.parse(response.body))
