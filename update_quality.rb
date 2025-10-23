require 'award'

def update_quality(awards)
  awards.each do |award|
    if award.name != 'Blue First' && award.name != 'Blue Compare'
      award.quality -= 1 if (award.quality > 0) && (award.name != 'Blue Distinction Plus')
    elsif award.quality < 50
      award.quality += 1
      if award.name == 'Blue Compare'
        award.quality += 1 if (award.expires_in < 11) && (award.quality < 50)
        award.quality += 1 if (award.expires_in < 6) && (award.quality < 50)
      end
    end
    award.expires_in -= 1 if award.name != 'Blue Distinction Plus'
    if award.expires_in < 0
      if award.name != 'Blue First'
        if award.name != 'Blue Compare'
          award.quality -= 1 if (award.quality > 0) && (award.name != 'Blue Distinction Plus')
        else
          award.quality = award.quality - award.quality
        end
      elsif award.quality < 50
        award.quality += 1
      end
    end
  end
end
