categories = [
  { name: "Matematik", description: "Temel matematik dersleri" },
  { name: "Fen Bilgisi", description: "Doğa bilimleri ve genel fen konuları" },
  { name: "Türkçe", description: "Dil ve edebiyat dersleri" },
  { name: "İngilizce", description: "İngilizce dil eğitimi" },
  { name: "Tarih", description: "Tarih ve sosyal bilimler" },
  { name: "Coğrafya", description: "Dünya coğrafyası ve bölge bilgisi" },
  { name: "Fizik", description: "Fizik bilimleri dersleri" },
  { name: "Kimya", description: "Kimya bilimleri dersleri" },
  { name: "Biyoloji", description: "Yaşam bilimleri dersleri" }
]

categories.each do |category_attrs|
  Category.find_or_create_by!(name: category_attrs[:name]) do |category|
    category.description = category_attrs[:description]
  end
end

puts "#{Category.count} kategori oluşturuldu."
