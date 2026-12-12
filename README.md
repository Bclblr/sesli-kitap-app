# Kitaplık — dijital yayın ve e-kitap okuyucu
React Native / Expo ve Supabase ile Android ve iOS uygulaması. Mevcut koyu yeşil-altın tasarım korunur.

## Kurulum
- Supabase projesi etkin olmalıdır. Mevcut `books` ve `admins` şeması/politikaları doğrulandıktan sonra `supabase/ebook_setup.sql` dosyasını bir kez uygulayın.
- `npm ci`, `npm run typecheck`, `npm run start:tunnel`.
- Profil → Ayarlar (çark) → Yönetim paneli: yalnızca mevcut `admins` tablosundaki hesaplar.

## Yayın akışı
1. Kitap adı, yazar, tür, çevirmen, açıklama ve orijinal kaynak bağlantısını girin.
2. Kapak yükleyin; bölüm ekleyip metni yapıştırın veya UTF-8 TXT yükleyin.
3. Eser ve çeviri haklarını doğrulayın; taslak veya yayında durumunu seçip kaydedin.
4. Yayımlanan, hazır ve ücretsiz kitaplar katalog, arama ve kitaplıkta görünür.
5. Okuma konumu kullanıcı hesabına göre cihazda saklanır; kitaplık ve kitap açılışları mevcut Supabase tablolarına kaydedilir.

Eski ses kayıtları silinmez; uygulama bunlara erişmez. Eski kitaplar metin eklenip yeniden yayımlanıncaya kadar yeni katalogda görünmez. EPUB/PDF içe aktarma ve cihazlar arası ilerleme eşitleme bu sürümde yoktur.
