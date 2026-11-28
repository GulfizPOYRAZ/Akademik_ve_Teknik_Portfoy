# Acil Servis Veri Analizi

Bu proje, 2024 yılına ait 5.000 acil servis ziyaret kaydı ve 5 hastaneyi kapsayan bir veri analizi çalışmasıdır.

Çalışmada Python ve Google Colab ile istatistiksel analizler gerçekleştirilmiş, Power BI ile etkileşimli rapor hazırlanmış ve analiz sonuçları PowerPoint sunumuna dönüştürülmüştür.

## Projenin Amacı

Acil servislerde hasta akışını, bekleme sürelerini ve hizmet performansını veri odaklı yöntemlerle incelemek; sağlık hizmetleri yönetiminde karar alma süreçlerini destekleyebilecek bulgular sunmak.

## Projenin Kapsamı

- Acil servis ziyaretlerinin ve bölgesel dağılımın incelenmesi
- Aciliyet düzeylerinin karşılaştırılması
- Bekleme süreleri ve hizmet aşamalarının analizi
- Hasta sonuçları ve memnuniyetinin değerlendirilmesi
- Hastane performansı ve kapasite göstergelerinin karşılaştırılması
- Zamansal değişim ve ziyaret yoğunluğunun incelenmesi
- İstatistiksel testler ve çok değişkenli regresyon analizi

## Kullanılan Teknolojiler

- **Python ve Pandas:** Veri hazırlama ve analiz
- **Google Colab:** Python çalışma ortamı
- **İstatistiksel analiz:** Tanımlayıcı istatistikler, hipotez testleri ve regresyon
- **Power BI:** Etkileşimli görselleştirme ve raporlama
- **PowerPoint:** Analiz sonuçlarının sunumu

## Proje Dosyaları

### Python Analizi

[Analiz defterini görüntüle](Acil_Servis_Veri_Analizi.ipynb)

### Power BI Raporu

[Power BI raporunu görüntüle veya indir](Acil_Servis_Analizi.pbix)

*PBIX dosyasının etkileşimli olarak incelenmesi için Power BI Desktop kullanılabilir.*

### PowerPoint Sunumu

[PowerPoint sunumunu görüntüle veya indir](Acil_Servis_Analizi_Sunumu.pptx)

### Veri Dosyaları

- [Orijinal veri dosyası](ER%20Bekleme%20S%C3%BCresi%20Veri%20K%C3%BCmesi.csv)
- [Türkçe veri dosyası](Acil_Servis_Verileri_TR.csv)
- [Veri seti açıklaması](Acil%20Servis%20Bekleme%20S%C3%BCresi%20Verilerine%20Genel%20Bak%C4%B1%C5%9F.txt)

**Veri kaynağı:** Kaggle — ER Wait Time Dataset

## Genel Bulgular

- Toplam **5.000 ziyaret kaydı** incelenmiştir.
- Genel ortalama bekleme süresi **81,92 dakikadır**.
- Aciliyet düzeyi yükseldikçe ortalama bekleme süresinin azaldığı gözlenmiştir.
- Hemşire başına düşen hasta sayısı ile ortalama bekleme süresi arasında belirgin bir ilişki görülmüştür.
- Bekleme aşamaları arasında en uzun ortalama süre **45,39 dakika** ile sağlık profesyoneline ulaşma aşamasındadır.

## Analizin Sınırları

Bu çalışma, veri setinde yer alan kayıtlar ve değişkenlerle sınırlıdır. Bulgular, incelenen veriler dışındaki hastanelere doğrudan genellenemez. Değişkenler arasında gözlenen ilişkiler tek başına nedensellik kanıtlamaz.

Verilerin simüle edilmiş olması durumunda bulgular, gerçek hastane performansı veya gerçek hasta deneyimi olarak yorumlanmamalıdır.

## Hazırlayan

**Gülfiz Poyraz**

İş Zekâsı ve Veri Analitiği

Python · İstatistiksel Analiz · Power BI
