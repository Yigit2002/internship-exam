# SmartClass - Uzaktan Eğitim Platformu

Rails 8 ile geliştirilmiş basit bir uzaktan eğitim platformu.

## Kurulum

```bash
bundle install

rails db:create
rails db:migrate

rails db:seed

rails server
```

## Özellikler

- Öğretmen/Öğrenci rolleri
- Ders oluşturma ve yönetimi
- Ders kayıt sistemi
- Değerlendirme ve yorum sistemi
- API endpoints (/api/v1)

## API Endpoints

- `GET /api/v1/courses` - Tüm dersler
- `GET /api/v1/courses/:id` - Ders detayı
- `GET /api/v1/teachers` - Tüm öğretmenler  
- `GET /api/v1/teachers/:id` - Öğretmen detayı

## Teknolojiler

- Ruby 3.3
- Rails 8.0.3
- SQLite3
- TailwindCSS + DaisyUI

![alt text](image-2.png)
![alt text](image-3.png)
![alt text](image-1.png)
![alt text](image.png)
