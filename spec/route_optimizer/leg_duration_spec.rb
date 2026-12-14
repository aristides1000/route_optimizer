# frozen_string_literal: true

require 'spec_helper'

RSpec.describe RouteOptimizer, '.leg_duration_hours' do
  it 'calculates transit hours using BigDecimal precision' do
    hours = described_class.leg_duration_hours(distance_km: 150, avg_speed_kmh: 60)

    expect(hours).to eq(BigDecimal('2.5'))
  end

  it 'raises InvalidRouteError when speed is zero or negative' do
    expect { described_class.leg_duration_hours(distance_km: 100, avg_speed_kmh: 0) }
      .to raise_error(RouteOptimizer::InvalidRouteError)
  end
end
