# frozen_string_literal: true

# Represents an award with a name, expiration date, and quality level.
class Award
  attr_accessor :name, :expires_in, :quality

  NAMES = [
    NORMAL = 'NORMAL ITEM',
    BLUE_FIRST = 'Blue First',
    BLUE_COMPARE = 'Blue Compare',
    BLUE_DISTINCTION_PLUS = 'Blue Distinction Plus',
    BLUE_STAR = 'Blue Star'
  ].freeze

  def initialize(name, expires_in, quality)
    @name = name
    @expires_in = expires_in
    @quality = quality
  end

  # updates based on current expiration
  def update_quality!
    case @name
    when BLUE_FIRST
      blue_first_update_quality!
    when BLUE_COMPARE
      blue_compare_update_quality!
    when BLUE_DISTINCTION_PLUS
      # Quality does not change
    when BLUE_STAR
      blue_star_update_quality!
    when NORMAL
      normal_update_quality!
    end
  end

  # if needed, can add methods for backward compatibility with Struct version
  # if award behavior becomes more complex, can refactor into subclasses, ex. BlueFirstAward < Award

  private

  def blue_first_update_quality!
    return unless @quality < 50

    @quality += @expires_in >= 0 ? 1 : 2
    @quality = 50 if @quality > 50
  end

  def blue_compare_update_quality!
    if @expires_in >= 0
      return unless @quality < 50

      @quality += if @expires_in < 5
                    3
                  elsif @expires_in < 10
                    2
                  else
                    1
                  end
      @quality = 50 if @quality > 50
    else
      @quality = 0
    end
  end

  def blue_star_update_quality!
    return unless @quality.positive?

    @quality -= @expires_in.negative? ? 4 : 2
    @quality = 0 if @quality.negative?
  end

  def normal_update_quality!
    return unless @quality.positive?

    @quality -= @expires_in.negative? ? 2 : 1
    @quality = 0 if @quality.negative?
  end
end
