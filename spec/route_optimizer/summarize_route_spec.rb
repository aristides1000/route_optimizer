# frozen_string_literal: true

require 'spec_helper'

RSpec.describe RouteOptimizer, '.summarize_route' do
  include_context 'with sample route legs'

  it 'aggregates total distance, total duration, and leg count' do
    summary = described_class.summarize_route(legs: route_legs)

    expect(summary).to eq(total_km: BigDecimal('345.0'), total_hours: BigDecimal('4.5'), leg_count: 2)
  end

  it 'raises InvalidRouteError when legs list is empty' do
    expect { described_class.summarize_route(legs: []) }.to raise_error(RouteOptimizer::InvalidRouteError)
  end
end
