# Klinik Tez Yazımı ve Biyostatistik Analizi

## Proje Hakkında

Bu proje, klinik araştırma verilerinin Python ile hazırlanması, temizlenmesi, biyostatistiksel yöntemlerle analiz edilmesi ve sonuçların görselleştirilmesi amacıyla yürütülen bir çalışmadır.

GitHub'da paylaşılan analiz örneğinde, gerçek katılımcı verileri yerine **80 sentetik katılımcı kaydı** kullanılmıştır.

Çalışma, veri analizi ve biyostatistiksel raporlama süreçlerini uygulamalı olarak göstermektedir.

## Veri Seti

- 40 hasta grubu
- 40 kontrol grubu
- Toplam 80 sentetik katılımcı

İncelenen veri türleri:

- Saf ses odyometrisi
- Konuşma odyometrisi
- Timpanometri
- Dizziness Handicap Inventory (DHI)
- Video Head Impulse Test (vHIT)
- Videonistagmografi (VNG)

## Kullanılan Teknolojiler

- Python
- Pandas
- NumPy
- SciPy
- Matplotlib
- Microsoft Excel
- Google Colab

## Analiz Yöntemleri

Veri hazırlama ve kalite kontrol işlemlerinin ardından aşağıdaki istatistiksel yöntemler uygulanmıştır:

- Tanımlayıcı istatistikler
- Shapiro–Wilk normallik testi
- Bağımsız örneklem t testi
- Welch t testi
- Mann–Whitney U testi
- Ki-kare testi
- Fisher kesin testi
- Spearman korelasyon analizi
- Friedman testi

## Görselleştirme Çalışmaları

Matplotlib kullanılarak altı görsel hazırlanmıştır.

### 1. DHI Hasta ve Kontrol Karşılaştırması

![DHI Grup Karşılaştırması](01_DHI_Hasta_Kontrol_Karsilastirmasi.png)

### 2. DHI Puanlarının Dağılımı

![DHI Dağılımı](02_DHI_Dagilimi_Hasta_Kontrol.png)

### 3. İşitme Kaybı Dereceleri

![İşitme Kaybı](03_Isitme_Kaybi_Dereceleri.png)

### 4. DHI ve İşitme Düzeyi Korelasyonu

![Korelasyon Analizi](04_DHI_Isitme_Korelasyonu_Ozet.png)

### 5. İstatistiksel Grup Karşılaştırması

![İstatistiksel Karşılaştırma](05_Istatistiksel_Grup_Karsilastirmasi.png)

### 6. Genel Bulgular ve Analiz Yöntemleri

![Genel Bulgular](06_Genel_Bulgular_ve_Yontemler.png)

## Temel Bulgular

Sentetik veri setinde:

- Hasta grubunun ortalama işitme eşiği kontrol grubundan yüksek bulunmuştur.
- Hasta grubunun konuşmayı ayırt etme ortalaması daha düşüktür.
- DHI toplam puanları hasta grubunda daha yüksektir.
- Üç ölçütün grup karşılaştırmalarında p < 0,001 sonucu elde edilmiştir.
- DHI puanı ile işitme eşiği arasındaki grup içi Spearman korelasyonları istatistiksel olarak anlamlı bulunmamıştır.

## Proje Dosyaları

- `Klinik_Tez_Sentetik_Veriler.xlsx` — Sentetik veri seti
- `Klinik_Tez_Biyostatistik_Analizi.py` — İstatistiksel analiz kodu
- `Klinik_Biyostatistik_Analiz_Sonuclari.xlsx` — Analiz sonuçları
- `Klinik_Tez_Sentetik_Veriler_analizi.ipynb` — Google Colab analiz ve görselleştirme not defteri
- `01–06` numaralı PNG dosyaları — Portföy grafik ve rapor görselleri

## Çalışmanın Sınırlılıkları

Paylaşılan örnek çalışma sentetik veriler üzerinden hazırlanmıştır. Sonuçlar gerçek hastalara veya farklı klinik popülasyonlara genellenemez.

İstatistiksel ilişkiler tek başına nedensellik kanıtı olarak değerlendirilmemelidir.

Bu depo, Python ile klinik veri analizi, istatistiksel değerlendirme, görselleştirme ve raporlama becerilerini göstermek amacıyla sunulmaktadır.
