# APOYA BASMA — Çevrimiçi Sıralama Paketi

Bu paket, oyunu Vercel üzerinde yayınlar ve herkesin aynı liderlik tablosunu kullanmasını sağlar.

## Gereken ücretsiz hesaplar
- GitHub: proje dosyalarını depolamak için
- Vercel Hobby: site ve `/api/leaderboard` sunucu fonksiyonu için
- Neon Free: PostgreSQL veritabanı için

## Yayına alma (Vercel + Neon)

### 1. Neon veritabanı oluştur
1. Neon hesabında yeni bir PostgreSQL projesi aç.
2. Proje panelindeki **Connect** düğmesine bas.
3. Pooled connection string (hostname içinde `-pooler` bulunan bağlantı) seç ve kopyala.
4. Bağlantı adresini kimseyle paylaşma; GitHub'a veya HTML dosyasına koyma.

API ilk açıldığında tabloları otomatik oluşturur. İstersen `schema.sql` dosyasını Neon SQL Editor'da da çalıştırabilirsin; otomatik kurulumla aynı tablo/index'leri oluşturur.

### 2. GitHub'a yükle
1. Bu ZIP'i bilgisayarında bir klasöre çıkart.
2. GitHub'da yeni ve boş bir repository oluştur.
3. ZIP'ten çıkan dosyaları (özellikle `index.html`, `api/`, `package.json`, `vercel.json`) repository'nin ana dizinine yükle. `api` klasörünü kaybetme.
4. Commit et.

### 3. Vercel'de yayınla
1. Vercel'e giriş yap ve **Add New → Project** seç.
2. GitHub repository'sini içe aktar.
3. Framework Preset: **Other** (veya otomatik algılanan statik proje), Root Directory: `./` olsun.
4. Deploy'e bas.

### 4. Veritabanı bağlantısını gizli ortam değişkeni olarak ekle
1. Vercel projesi → **Settings → Environment Variables** bölümüne git.
2. `DATABASE_URL` adında değişken oluştur.
3. Değer alanına Neon panelinden kopyaladığın bağlantı adresini yapıştır.
4. Production, Preview ve Development ortamlarından uygun olanları seç (en az Production).
5. Kaydet ve **Deployments → Redeploy** ile yeniden dağıt.

### 5. Kontrol et
- Yayın adresinin sonuna `/api/leaderboard` ekle. İlk çağrıda `entries: []` benzeri JSON dönmesi, API'nin veritabanına eriştiğini gösterir.
- Oyunu aç, bir oyuncu adı seç (Misafir adı çevrimiçi sıralamaya gönderilemez), tur yap ve **Skoru Sıralamaya Gönder** düğmesine bas.
- 🏆 düğmesinden Tüm zamanlar / Bu hafta / Bugün sıralamalarını gör.
- Başka cihazdan siteyi açtığında aynı tablo görünmelidir.

## Önemli notlar
- `DATABASE_URL` yalnızca Vercel Environment Variables içinde bulunur; istemci HTML'ine veya GitHub'a eklenmez.
- Sıralama oyuncu adına göre en yüksek skoru gösterir; aynı adın en iyi skoru listelenir. Oyuncu adları benzersiz hesap değildir.
- İstemciden gelen skorlar basit sınır ve hız kontrollerinden geçer; bu, oyun skorlarını hileye karşı kesin olarak doğrulamaz. Tam hile koruması için sunucu tarafından doğrulanabilir oyun oturumu/oyun simülasyonu gerekir.
- Ücretsiz planların kota ve uygun kullanım sınırları vardır. Vercel Hobby kişisel ve ticari olmayan projeler içindir; Neon Free'nin de aylık işlem/depolama kotaları bulunur.
- Daha önce bir veritabanı bağlantı şifresini sohbet veya herkese açık yerde paylaştıysan Neon panelinden o parolayı yenile ve yeni bağlantıyı Vercel'e koy.

## Dosyalar
- `index.html`: oyun arayüzü, çevrimiçi sıralama bağlantısı ve gömülü medya
- `api/leaderboard.js`: güvenli sunucu API'si (GET sıralama, POST skor gönderme)
- `schema.sql`: veritabanı şeması
- `package.json`: Neon serverless driver bağımlılığı
- `vercel.json`: API fonksiyonu ayarı
