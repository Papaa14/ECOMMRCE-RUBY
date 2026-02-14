module ApplicationHelper
  def icon_for_category(category)
    case category.downcase
    when 'clothing'     then '👕' 
    when 'shoes'        then '👟'
    when 'accessories'  then '👜'
    when 'activewear'   then '🏋️'
    when 'inspiration'  then '✨'
    when 'gifts'        then '🎁'
    when 'utensils'     then '🍴'
    when 'bags'         then '🛍️'
    else '📦' # Default icon
    end
  end
end
