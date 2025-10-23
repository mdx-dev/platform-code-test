require 'award'

def update_quality(awards)
  awards.each do |award|
    award.expires_in -= 1 if award.name != Award::BLUE_DISTINCTION_PLUS

    award.update_quality!
  end
end
