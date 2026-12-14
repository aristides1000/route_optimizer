# frozen_string_literal: true

RSpec.shared_context 'with sample route legs' do
  let(:route_legs) do
    [
      { origin: 'CCS', destination: 'VAL', distance_km: '160.0', avg_speed_kmh: '80.0' },
      { origin: 'VAL', destination: 'BQTO', distance_km: '185.0', avg_speed_kmh: '74.0' }
    ]
  end
end
