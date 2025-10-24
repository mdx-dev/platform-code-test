# frozen_string_literal: true

require 'pry'

class Award
  NAMES = [
    BLUE_FIRST = 'Blue First',
    BLUE_DISTINCTION_PLUS = 'Blue Distinction Plus',
    BLUE_COMPARE = 'Blue Compare',
    BLUE_STAR = 'Blue Star',
    NORMAL_ITEM = 'NORMAL ITEM'
  ].freeze

  QUALITY_MAX = 50
  QUALITY_MIN = 0

  attr_accessor :name, :expires_in, :quality

  def initialize(name, expires_in, quality)
    @name = name
    @expires_in = expires_in
    @quality = quality
  end

  def expired?
    @expires_in < 0
  end

  def update_quality!
    @expires_in -= 1 unless @name == BLUE_DISTINCTION_PLUS

    case @name
    when BLUE_FIRST
      update_quality_blue_first
    when BLUE_DISTINCTION_PLUS
      update_quality_blue_distinction_plus
    when BLUE_COMPARE
      update_quality_blue_compare
    when BLUE_STAR
      update_quality_blue_star
    when NORMAL_ITEM
      update_quality_normal_item
    end
  end

  private

  def update_quality_blue_first
    return unless @quality < QUALITY_MAX

    @quality += expired? ? 2 : 1
    @quality = QUALITY_MAX if @quality > QUALITY_MAX
  end

  def update_quality_blue_distinction_plus
    @quality = 80 if @quality != 80
  end

  def update_quality_blue_compare
    return @quality = 0 if expired?
    return if @quality >= QUALITY_MAX

    quality_change =
      if @expires_in < 5
        3
      elsif expires_in < 10
        2
      else
        1
      end

    @quality += quality_change
    @quality = QUALITY_MAX if @quality > QUALITY_MAX
  end

  def update_quality_blue_star
    return if @quality <= QUALITY_MIN

    @quality -= expired? ? 4 : 2
    @quality = QUALITY_MIN if @quality < QUALITY_MIN
  end

  def update_quality_normal_item
    return if @quality <= QUALITY_MIN

    quality_change = expired? ? 2 : 1

    @quality -= quality_change
    @quality = QUALITY_MIN if @quality < QUALITY_MIN
  end
end
