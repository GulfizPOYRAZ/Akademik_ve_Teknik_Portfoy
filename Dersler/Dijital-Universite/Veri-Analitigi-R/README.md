# Hastane Acil Servis (ER) Bekleme Süreleri Analizi — R Uygulamaları

## Proje Amacı ve Araştırma Sorusu
Bu proje, **Dijital Üniversite'deki Veri Analitiği dersleri** (Prof. Dr. Burhaneddin Sandıkçı, Dr. Mehmet Yasin, Dr. Mehmet Ali Ergün ve Dr. Ömer Faruk Beyca) kapsamında **ER Wait Time (`Acil_Servis_Verileri_TR.csv`)** veri seti kullanılarak geliştirilmektedir. Veri seti 5.000 acil servis ziyaret kaydı ve 19 sütundan oluşmaktadır.

- **Araştırma Sorusu:** Acil servise başvuran hastaların bekleme süreleri ve triyaj/aciliyet düzeyleri ile hasta memnuniyeti arasında nasıl bir ilişki vardır; bu verilerden elde edilen bulgular nedensellik mi yoksa yalnızca korelasyon mu gösterir?
- **Yöntem Notu:** Veri seti gözlemsel bir çalışmaya (*observational study*) dayandığı için değişkenler arasında yalnızca **korelasyon** incelenmekte; karıştırıcı değişkenler (*confounding variables*) nedeniyle doğrudan nedensellik iddiasında bulunulmamaktadır. Taburcu sonrası anketlerde oluşabilecek yanıt alamama (*non-response*) ve gönüllü yanıt (*voluntary response*) yanlılıkları dikkate alınmaktadır.

## Depo Yapısı
- `Modul1/` — 1. Modül (6 Hafta)
- `Modul2/` — 2. Modül (6 Hafta)
- `Modul3/` — 3. Modül (5 Hafta)
- `Modul4/` — 4. Modül (5 Hafta)
- `data/Acil_Servis_Verileri_TR.csv` — Tüm analizlerin omurga veri seti

## Tamamlanan Haftalar

### Modül 1 — Hafta 1 (`Modul1/Ders01_Temeller.R` ve `Modul1/Ders01_Kitap_Notu.md`)
- `#` yorum satırlarıyla proje kimliği, çalışma türü ve değişken türlerinin belgelenmesi (Sürekli, Kesikli, Nominal, Ordinal)
- R aritmetik operatörleri (`+`, `-`, `*`, `/`, `^`, `**`, `%/%`, `%%`) ve işlem önceliğiyle bekleme süresi dönüşümleri (`155` dk ve `PAT-00001`: `105` dk)
- Değişken atama operatörleri (`<-`, `=`, `->`), büyük/küçük harf duyarlılığı ve adlandırma kuralları
- Temel R veri türleri (`numeric`, `integer`, `character`, `logical`) ve `class()` doğrulaması
- `c()` fonksiyonu ile farklı veri türlerini birleştirme ve `character` tip dönüşümü analizi

- **Veri Seti:** [Acil_Servis_Verileri_TR.csv](../../../Portfolyo-Projeleri/Acil-Servis-Veri-Analizi/Acil_Servis_Verileri_TR.csv) — Tüm analizlerin omurga veri seti *(mevcut dosyaya tıklanabilir bağlantı; tekrar kopyalanmadı)*
