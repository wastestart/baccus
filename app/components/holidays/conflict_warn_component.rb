# frozen_string_literal: true

class Holidays::ConflictWarnComponent < ApplicationComponent
  attr_reader :holidays, :warn_level, :holiday_entitlement_checks

  def initialize(holidays, warn_level, holiday_entitlement_checks)
    @holidays = holidays
    @warn_level = warn_level
    @holiday_entitlement_checks = holiday_entitlement_checks
  end

  def bg_color
    case 
    when warn_level.nil?
      "bg-blue-50"
    when @holidays.count >= warn_level.stop_level 
      "bg-red-50"
    when @holidays.count >= warn_level.warn_level
      "bg-yellow-50"
    else
      "bg-green-50"
    end
  end

  def text_header_color
    case 
    when warn_level.nil?
      "text-blue-800"
    when @holidays.count >= warn_level.stop_level 
      "text-red-800"
    when @holidays.count >= warn_level.warn_level
      "text-yellow-800"
    else
      "text-green-800"
    end
  end

  def text_body_color
    case 
    when warn_level.nil?
      "text-blue-700"
    when @holidays.count >= warn_level.stop_level 
      "text-red-700"
    when @holidays.count >= warn_level.warn_level
      "text-yellow-700"
    else
      "text-green-700"
    end
  end

  def text_header 
    case 
    when warn_level.nil?
      "No Warning Level Set"
    when @holidays.count >= warn_level.stop_level 
      "Stop Level Reached"
    when @holidays.count >= warn_level.warn_level
      "Warning Level Reached"
    else
      "No Warning"
    end
  end

  def text_body
    case 
    when warn_level.nil?
      "There are no warning levels configured for this location and role. Contact your administrator to set up warning levels."
    when @holidays.count >= warn_level.stop_level 
      "The number of holidays for this location and role during this period has reached the stop level of #{warn_level.stop_level}."
    when @holidays.count >= warn_level.warn_level
      "The number of holidays for this location and role during this period has has reached the warning level of #{warn_level.warn_level}."
    else
      "The number of holidays for this location and role has not reached any warning level."
    end
  end

  def icon 
    case 
    when warn_level.nil?
      render Holidays::ConflictNoIconComponent.new 
    when @holidays.count >= warn_level.stop_level 
      render Holidays::ConflictStopIconComponent.new 
    when @holidays.count >= warn_level.warn_level
      render Holidays::ConflictWarnIconComponent.new 
    else
      render Holidays::ConflictOkIconComponent.new 
    end
  end

  def holiday_entitlement_icon 
    if holiday_entitlement_warning?
      render Holidays::ConflictStopIconComponent.new 
    else
      render Holidays::ConflictNoIconComponent.new 
    end
  end

  def holiday_entitlement_bg_color
    if holiday_entitlement_warning?
      "bg-red-50"
    else 
      "bg-blue-50"
    end
  end

  def holiday_entitlement_text_header_color
    if holiday_entitlement_warning?
      "text-red-800"
    else
      "text-blue-800"
    end
  end

  def holiday_entitlement_text_body_color
    if holiday_entitlement_warning?
      "text-red-700"
    else 
      "text-blue-700"
    end
  end

  private 

  def holiday_entitlement_warning?
    holiday_entitlement_checks.any? { |check| check.proposed_remaining_days < 0 }
  end
end
