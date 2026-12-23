# ==============================================================================
# PROJE: Hastane Acil Servis (ER) Bekleme Süreleri Ön Analizi (Ders 1)
# VERİ SETİ: Acil_Servis_Verileri_TR.csv (ER Wait Time - 5000 gözlem, 19 sütun)
# ÇALIŞMA TÜRÜ: Gözlemsel Çalışma (Observational Study) -> Yalnızca korelasyon
# ==============================================================================

# ------------------------------------------------------------------------------
# 1. ADIM: PROJE KİMLİĞİ, HİPOTEZLER VE DEĞİŞKEN TÜRLERİ SINIFLANDIRMASI
# ------------------------------------------------------------------------------

# TEMEL ARAŞTIRMA SORUSU
# Acil servise başvuran hastaların bekleme süreleri ve triyaj/aciliyet düzeyleri
# ile hasta memnuniyeti arasında nasıl bir ilişki vardır; bu verilerden elde
# edilen bulgular nedensellik mi yoksa yalnızca korelasyon mu gösterir?

# BİLİMSEL HİPOTEZLER (1. DERS KAVRAMLARI)
# - Hipotez 1 (Korelasyon): Toplam bekleme süresi uzadıkça hasta memnuniyeti düşer.
# - Hipotez 2 (Nedensellik): Rastgele atama olmadığı için yalnızca ilişki
#   saptanabilir; karıştırıcı değişkenler nedeniyle nedensellik kurulamaz.
# - Hipotez 3 (Yanlılık): Memnuniyet anketlerinde yanıt alamama (non-response)
#   ve gönüllü yanıt (voluntary response) yanlılığı ortaya çıkmış olabilir.

# DEĞİŞKEN TÜRLERİ SINIFLANDIRMASI (SLAYT 15 EŞLEŞTİRMESİ)
# - Kayıt/Triyaj/Bekleme Süreleri (dk)      : Sayısal (Nicel) - Sürekli  -> numeric
# - Hemşire Başına Hasta / Uzman / Kapasite : Sayısal (Nicel) - Kesikli  -> integer (L ile)
# - Bölge / Hastane Adı / Hasta Sonucu      : Kategorik (Nitel) - Nominal -> character
# - Aciliyet Düzeyi / Memnuniyet (1-5)      : Kategorik (Nitel) - Ordinal -> character

# ------------------------------------------------------------------------------
# 2. ADIM: TEMEL ARİTMETİK OPERATÖRLER, İŞLEM ÖNCELİĞİ VE SÜRE DÖNÜŞÜMÜ
# ------------------------------------------------------------------------------

# Ders notundaki işlem önceliği ve operatör kontrolleri
1 + 2 * 3 - 5        # [1] 2
(1 + 2) * 3 - 5      # [1] 4
(1 + 2) * 3 - 5^2    # [1] -16
2 ** 3               # [1] 8  (Üs alma - 1. yol)
2 ^ 3                # [1] 8  (Üs alma - 2. yol)

# Uygulama föyündeki örnek (155 dakika)
bekleme_dk <- 155
tam_saat <- bekleme_dk %/% 60       # Tam sayı bölmesi: Kaç tam saat? -> 2
kalan_dakika <- bekleme_dk %% 60    # Modulo: Geriye kaç dakika kaldı? -> 35
saat_ondalik <- bekleme_dk / 60     # Standart bölme -> 2.583333

tam_saat
kalan_dakika
saat_ondalik

# Acil_Servis_Verileri_TR.csv ilk hasta kaydı (PAT-00001: 105 dakika)
pat1_bekleme <- 105
pat1_saat <- pat1_bekleme %/% 60    # Tam saat -> 1
pat1_kalan_dk <- pat1_bekleme %% 60 # Kalan dakika -> 45
pat1_ondalik <- pat1_bekleme / 60   # Ondalıklı saat -> 1.75

pat1_saat
pat1_kalan_dk
pat1_ondalik

# ------------------------------------------------------------------------------
# 3. ADIM: DEĞİŞKEN ATAMA, ADLANDIRMA KURALLARI VE BÜYÜK/KÜÇÜK HARF DUYARLILIĞI
# ------------------------------------------------------------------------------

# Sol taraf (LHS): değişken adı | Sağ taraf (RHS): nesneyi oluşturan kod
x <- 4
y = 7
x + 1                 # [1] 5
y * y                 # [1] 49

# Sağdan atama (->)
2 + 2 -> sagdan_atama
sagdan_atama          # [1] 4

# Üzerine yazarak güncelleme (geri alınamaz)
x <- 1 + 2 + 3 + 4
x                     # [1] 10

# Geçerli ve geçersiz değişken adlandırma
benim_adim_ahmet <- 3 * 5 + 7   # Geçerli
benim_adim_ahmet                # [1] 22

# Aşağıdaki satır boşluk içerdiği için çalıştırılırsa HATA verir:
# benim adim_ahmet <- 3 * 5 + 7  # Error: unexpected symbol in "benim adim_ahmet"

# Büyük/küçük harf duyarlılığı
my_variable <- 10
MY_VARIABLE <- 20
my_variable           # [1] 10
MY_VARIABLE           # [1] 20

# ------------------------------------------------------------------------------
# 4. ADIM: TEMEL R VERİ TÜRLERİ VE class() İLE DOĞRULAMA
# ------------------------------------------------------------------------------

# Uygulama föyündeki örnek hasta kaydı
sure_dk <- 45.5                     # Ondalıklı sayı -> numeric
hasta_yasi <- 62L                   # Sonuna L eklendiği için tam sayı -> integer
triyaj_seviyesi <- "Yuksek"         # Metin ifadesi -> character
memnun_mu <- FALSE                  # Mantıksal (Boolean) değer -> logical

class(sure_dk)                      # [1] "numeric"
class(hasta_yasi)                   # [1] "integer"
class(triyaj_seviyesi)              # [1] "character"
class(memnun_mu)                    # [1] "logical"

# Acil_Servis_Verileri_TR.csv ilk hasta kaydı (PAT-00001)
pat1_sure_dk <- 105                 # Toplam Bekleme Süresi (dk) -> numeric
pat1_uzman_sayisi <- 3L             # Mevcut Uzman Sayısı (L ile) -> integer
pat1_aciliyet <- "Orta"             # Aciliyet Düzeyi -> character
pat1_taburcu_mu <- TRUE             # Hasta Sonucu "Taburcu" -> logical

class(pat1_sure_dk)                 # [1] "numeric"
class(pat1_uzman_sayisi)            # [1] "integer"
class(pat1_aciliyet)                # [1] "character"
class(pat1_taburcu_mu)              # [1] "logical"

# ------------------------------------------------------------------------------
# 5. ADIM: c() İLE BİRLEŞTİRME VE TİP DÖNÜŞÜMÜ TESTİ
# ------------------------------------------------------------------------------

# Ders notundaki örnek (Slayt 37)
x <- 4
y <- 4L
z <- "Hello World"
t <- TRUE
all_together <- c(x, y, z, t)
all_together                  # [1] "4" "4" "Hello World" "TRUE"
class(all_together)           # [1] "character"

# Uygulama föyündeki örnek hasta kaydı
ornek_hasta <- c(sure_dk, hasta_yasi, triyaj_seviyesi, memnun_mu)
ornek_hasta                   # [1] "45.5" "62" "Yuksek" "FALSE"
class(ornek_hasta)            # [1] "character"

# Acil_Servis_Verileri_TR.csv ilk hasta kaydı (PAT-00001)
pat1_kayit <- c(pat1_sure_dk, pat1_uzman_sayisi, pat1_aciliyet, pat1_taburcu_mu)
pat1_kayit                    # [1] "105" "3" "Orta" "TRUE"
class(pat1_kayit)             # [1] "character"
