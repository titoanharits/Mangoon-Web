module CarouselsHelper
  def carousel_url_helper(name)
    case name
    when "Desain Arsitektur"
      home_architecture_designs_path
    when "Interior & Landscape"
      home_interior_and_landscapes_path
    when "Service Tukang"
      home_servis_tukang_path
    when "Banugn & Renovasi"
      home_development_and_repairments_path
    when "Pagar & Kanopi"
      home_fence_and_canopies_path
    else
      nil
    end
  end
end
