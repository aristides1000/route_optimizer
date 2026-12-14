# frozen_string_literal: true

require 'bigdecimal'

# Calculates multi-leg terrestrial routes, cumulative distances, and transit durations.
module RouteOptimizer
  class InvalidRouteError < StandardError; end

  def self.leg_duration_hours(distance_km:, avg_speed_kmh:)
    validate_positive!(distance_km: distance_km, avg_speed_kmh: avg_speed_kmh)
    (BigDecimal(distance_km.to_s) / BigDecimal(avg_speed_kmh.to_s)).round(2)
  end

  def self.summarize_route(legs:)
    raise InvalidRouteError, 'Route must contain at least one leg' if legs.nil? || legs.empty?

    totals = aggregate_legs(legs)
    totals.merge(leg_count: legs.size)
  end

  def self.validate_positive!(distance_km:, avg_speed_kmh:)
    invalid = [distance_km, avg_speed_kmh].any? { |val| val.nil? || BigDecimal(val.to_s) <= 0 }
    raise InvalidRouteError, 'Distance and speed must be positive' if invalid
  end
  private_class_method :validate_positive!

  def self.aggregate_legs(legs)
    legs.each_with_object(total_km: BigDecimal('0'), total_hours: BigDecimal('0')) do |leg, acc|
      km = BigDecimal(leg.fetch(:distance_km).to_s)
      hours = leg_duration_hours(distance_km: km, avg_speed_kmh: leg.fetch(:avg_speed_kmh))
      acc[:total_km] += km
      acc[:total_hours] += hours
    end
  end
  private_class_method :aggregate_legs
end
