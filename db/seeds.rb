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

teachers_data = [
  {
    first_name: "Ahmet",
    last_name: "Yılmaz", 
    email_address: "ahmet.yilmaz@example.com",
    password: "password123",
    role: :teacher,
    biography: "10 yıllık deneyime sahip matematik öğretmeni. Üniversitede matematik bölümü mezunu."
  },
  {
    first_name: "Ayşe",
    last_name: "Kaya",
    email_address: "ayse.kaya@example.com", 
    password: "password123",
    role: :teacher,
    biography: "Fizik alanında uzman, 8 yıldır öğretmenlik yapıyor. Deneysel fizik konularında özellikle deneyimli."
  },
  {
    first_name: "Mehmet",
    last_name: "Demir",
    email_address: "mehmet.demir@example.com",
    password: "password123", 
    role: :teacher,
    biography: "Bilgisayar mühendisi ve yazılım geliştirici. 5 yıldır programlama dersleri veriyor."
  }
]

teachers = []
teachers_data.each do |teacher_data|
  teacher = User.find_or_create_by!(email_address: teacher_data[:email_address]) do |user|
    user.assign_attributes(teacher_data)
  end
  teachers << teacher
end

students_data = [
  {
    first_name: "Ali",
    last_name: "Özkan",
    email_address: "ali@hotmail.com",
    password: "123456",
    role: :student
  },
  {
    first_name: "Zeynep", 
    last_name: "Çelik",
    email_address: "zeynep@hotmail.com",
    password: "123456",
    role: :student
  },
  {
    first_name: "Burak",
    last_name: "Arslan", 
    email_address: "burak@hotmail.com",
    password: "123456",
    role: :student
  },
  {
    first_name: "Seda",
    last_name: "Güven",
    email_address: "seda@hotmail.com",
    password: "123456",
    role: :student
  },
  {
    first_name: "Emre",
    last_name: "Bulut",
    email_address: "emre@hotmail.com",
    password: "123456",
    role: :student
  }
]

students = []
students_data.each do |student_data|
  student = User.find_or_create_by!(email_address: student_data[:email_address]) do |user|
    user.assign_attributes(student_data)
  end
  students << student
end

courses_data = [
  {
    title: "Temel Matematik",
    description: "Temel matematik kavramları ve işlemler. Toplama, çıkarma, çarpma, bölme işlemleri.",
    level: "Başlangıç",
    price: 150.0,
    status: :active,
    category: "Matematik"
  },
  {
    title: "İleri Matematik", 
    description: "İleri düzey matematik konuları. Türev, integral ve diferansiyel denklemler.",
    level: "İleri",
    price: 300.0,
    status: :active,
    category: "Matematik"
  },
  {
    title: "Temel Fizik",
    description: "Fizik temel kavramları. Hareket, kuvvet ve enerji konuları.",
    level: "Orta",
    price: 200.0,
    status: :active,
    category: "Fizik"
  },
  {
    title: "Modern Fizik",
    description: "Kuantum fiziği ve relativite teorisi. İleri düzey fizik konuları.",
    level: "İleri", 
    price: 350.0,
    status: :active,
    category: "Fizik"
  },
  {
    title: "Web Programlama",
    description: "HTML, CSS ve JavaScript ile web sitesi geliştirme.",
    level: "Başlangıç",
    price: 250.0,
    status: :active,
    category: "Matematik"
  },
  {
    title: "Python Programlama",
    description: "Python programlama dili ile temel ve ileri düzey programlama.",
    level: "Orta",
    price: 280.0,
    status: :active,
    category: "Matematik"
  },
  {
    title: "Türkçe Dil Bilgisi",
    description: "Türkçe dilbilgisi kuralları ve yazım teknikleri.",
    level: "Başlangıç", 
    price: 120.0,
    status: :active,
    category: "Türkçe"
  },
  {
    title: "İngilizce Konuşma",
    description: "Günlük hayatta kullanılan İngilizce konuşma becerileri.",
    level: "Orta",
    price: 180.0,
    status: :active,
    category: "İngilizce"
  },
  {
    title: "Temel Kimya",
    description: "Atom yapısı, periyodik tablo ve kimyasal bağlar.",
    level: "Başlangıç",
    price: 160.0,
    status: :active,
    category: "Kimya"
  },
  {
    title: "Biyoloji Temelleri", 
    description: "Hücre biyolojisi ve canlıların temel özellikleri.",
    level: "Başlangıç",
    price: 140.0,
    status: :active,
    category: "Biyoloji"
  }
]

courses_data.each_with_index do |course_data, index|
  category = Category.find_by(name: course_data[:category])
  teacher = teachers[index % teachers.length]
  
  course = Course.find_or_create_by!(title: course_data[:title]) do |c|
    c.description = course_data[:description]
    c.level = course_data[:level]
    c.price = course_data[:price] 
    c.status = course_data[:status]
    c.category = category
    c.user = teacher
  end
end



