require 'net/http'
require 'uri'
require 'json'

class GeminiApi
  API_URL      = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent"
  CONTENT_TYPE = 'application/json'

  def initialize
    @api_key = ENV['GEMINI_API_KEY']
  end

  def call(prompt)
    uri = URI("#{API_URL}?key=#{@api_key}")

    http = Net::HTTP.new(uri.host, uri.port)
    http.use_ssl = true

    request = Net::HTTP::Post.new(uri.path + "?key=#{@api_key}", { 'Content-Type' => CONTENT_TYPE })
    request.body = {
      contents: [
        {
          parts: [
            { text: "#{prompt}. Return as json, without extra words." }
          ]
        }
      ]
    }.to_json

    response = http.request(request)

    JSON.parse(response.body)
  rescue => e
    { error: e.message }
  end
end
