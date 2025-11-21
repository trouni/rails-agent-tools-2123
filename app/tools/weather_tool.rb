require 'open-uri'

class WeatherTool < RubyLLM::Tool
  description "Use this to get weather information for a specific location based on latitude and longitude"
  param :latitude, desc: "Latitude (e.g., 52.5200)"
  param :longitude, desc: "Longitude (e.g., 13.4050)"

  def execute(latitude:, longitude:)
    url = "https://api.open-meteo.com/v1/forecast?latitude=#{latitude}&longitude=#{longitude}&current=temperature_2m,wind_speed_10m"

    response = URI.parse(url).read
    JSON.parse(response)
  rescue StandardError => e
    { error: e.message }
  end
end
