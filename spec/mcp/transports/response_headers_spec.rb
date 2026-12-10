# frozen_string_literal: true

# Rack 3 requires lowercase response header keys.
RSpec.describe 'transport SSE headers' do
  [FastMcp::Transports::RackTransport, FastMcp::Transports::StreamableHttpTransport].each do |transport|
    it "#{transport.name}::SSE_HEADERS uses lowercase keys" do
      keys = transport::SSE_HEADERS.keys

      expect(keys).to eq(keys.map(&:downcase))
    end
  end
end
