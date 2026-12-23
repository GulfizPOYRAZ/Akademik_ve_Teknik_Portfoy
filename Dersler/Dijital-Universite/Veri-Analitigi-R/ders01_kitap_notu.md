# Bölüm 1: R'a Giriş, Temel İstatistiksel Düşünce ve Veri Türleri

## 1.1. Proje Kimliği, Çalışma Tasarımı ve Değişken Sınıflandırması

İstatistik, en yalın tanımıyla "veriden öğrenme sanatı"dır ve betimsel (*descriptive*) ile çıkarımsal (*inferential*) olmak üzere iki temel dala ayrılır. Bu kitabın uygulama omurgasını oluşturan **Acil Servis Bekleme Süreleri (`Acil_Servis_Verileri_TR.csv` / ER Wait Time)** veri seti üzerinde gerçekleştirilecek ilk işlem, doğrudan hesaplamaya geçmeden önce verinin metodolojik sınırlarını ve değişken yapısını belgelemektir.

R programlama dilinde `#` işaretiyle başlayan satırlar yorum satırı olarak kabul edilir ve R tarafından kod olarak çalıştırılmaz. Bu nedenle `#` kullanımı (RStudio kısayolu: `Ctrl + Shift + C`), hem hata alınmasını önler—aksi halde R açıklama metnini kod sanarak `Error: unexpected symbol` veya `Error: object '...' not found` hatası üretir—hem de analizin tekrarlanabilirliğini sağlayan bir belgeleme standardı oluşturur.

Çalışma tasarımı açısından değerlendirildiğinde, bu veri seti araştırmacının sisteme müdahale etmediği ve hastalara **rastgele atama** (*random assignment*) uygulamadığı bir **gözlemsel çalışma** (*observational study*) niteliğindedir. Dolayısıyla Kronik Yorgunluk Sendromu (Deale vd., 1997) gibi randomize deneylerin aksine, bu veride bekleme süresi ile hasta memnuniyeti arasında saptanabilecek bulgular **nedensellik** (*causality*) değil, yalnızca **korelasyon** ortaya koyabilir. Ayrıca taburcu sonrası anketlerde oluşabilecek **yanıt alamama** (*non-response*) ve **gönüllü yanıt** (*voluntary response*) yanlılıkları, tıpkı 1936 seçim anketinde (*The Literary Digest*) görüldüğü gibi çıkarım sürecini etkileyebilecek riskler olarak kayıt altına alınmıştır.

| İstatistiksel Grup | Alt Tür | Veri Setindeki Sütun Örnekleri | Neden Bu Tür? | R Veri Tipi (`class`) |
| :--- | :--- | :--- | :--- | :--- |
| **Sayısal (Nicel)** | Sürekli | `Kayıt Süresi (dk)`, `Triyaj Süresi (dk)`, `Sağlık Profesyoneline Ulaşma Süresi (dk)`, `Toplam Bekleme Süresi (dk)` | Bir aralık içinde ondalıklı/kesintisiz değer alabilir; aritmetik işleme uygundur | `numeric` |
| **Sayısal (Nicel)** | Kesikli | `Hemşire Başına Hasta Sayısı`, `Mevcut Uzman Sayısı`, `Tesis Kapasitesi (Yatak)` | Yalnızca belirli sayılabilir tam sayı değerlerini alabilir | `integer` (`L` ile) |
| **Kategorik (Nitel)** | Nominal | `Hastane Adı`, `Bölge`, `Hasta Sonucu` | Kategoriler arasında doğal bir sıralama yoktur; aritmetik işlem yapılmaz | `character` |
| **Kategorik (Nitel)** | Ordinal | `Aciliyet Düzeyi`, `Hasta Memnuniyeti` (1–5) | Açık bir büyüklük veya öncelik sıralaması vardır; rakamla gösterilse bile aritmetik işleme uygun değildir | `character` |

## 1.2. Temel Aritmetik Operatörler ve Bekleme Süresi Dönüşümleri

Çalışma tasarımı ve değişken türleri belgelenen **ER Wait Time (`Acil_Servis_Verileri_TR.csv`)** veri setinde sayısal değişkenlerle yapılacak ilk işlem, dakika cinsinden kaydedilen bekleme sürelerini insan tarafından daha kolay yorumlanabilen saat ve dakika biçimine dönüştürmektir. R programlama dili, temel aritmetik işlemler (`+`, `-`, `*`, `/`), üs alma (`^` veya `**`) ve bölme ayrıştırma operatörleri (`%/%` ve `%%`) aracılığıyla bu dönüşümleri doğrudan ve hassas biçimde gerçekleştirir.

- **Tam sayı bölmesi (`%/%`):** Bölme işleminin yalnızca tam sayı bölümünü verir ve ondalık kısmı atar. Örneğin, uygulama föyündeki `155` dakikalık süre `60`'a bölündüğünde `2` tam saati; veri setinin ilk hastasına (`PAT-00001`) ait `105` dakikalık süre ise `1` tam saati üretir.
- **Modulo / kalan operatörü (`%%`):** Bölme işleminden geriye kalan tam değeri döndürür. Aynı değerler için `155 %% 60` işlemi `35` dakikayı, `105 %% 60` işlemi ise `45` dakikayı verir.
- **Standart bölme (`/`):** İşlemin ondalıklı sonucunu hesaplar (`155 / 60 = 2.583333` saat; `105 / 60 = 1.75` saat).

Ayrıca işlem önceliği örnekleri, parantezlerin ve üs alma operatörlerinin (`^` ve `**` eşdeğerdir; `2 ** 3 = 2 ^ 3 = 8`) hesaplama sonucunu nasıl belirlediğini göstermektedir: `1 + 2 * 3 - 5` ifadesi `2` üretirken, parantezli `(1 + 2) * 3 - 5` ifadesi `4`, üs alma eklenen `(1 + 2) * 3 - 5^2` ifadesi ise `-16` sonucunu vermektedir.

Pratik açıdan bu bulgu, acil servis verilerindeki ham bekleme sürelerinin (örneğin `PAT-00001` için `105` dakika) raporlama sırasında **1 saat 45 dakika** (`1.75` saat) olarak yorumlanabilmesini sağlar.

## 1.3. Değişken Atama, Adlandırma Kuralları ve Büyük/Küçük Harf Duyarlılığı

R programlama dilinde değişkenler veri saklamak için kullanılır ve içerikleri zaman içinde değiştirilebilir. Ancak bir değişkenin üzerine yeni bir değer yazıldığında (`x <- 1 + 2 + 3 + 4`) önceki değer (`4`) kalıcı olarak kaybolur ve bu işlem geri alınamaz.

Atama işlemlerinde en yaygın kullanılan operatör `<-` olmakla birlikte, `=` operatörü de aynı işlevi görür. Bu yapılarda sol taraf (**LHS**) daima değişken adını, sağ taraf (**RHS**) ise nesneyi oluşturan ifadeyi temsil eder. Buna ek olarak sağdan atama (`2 + 2 -> sagdan_atama`) da R'da geçerli bir sözdizimidir ve `4` değerini üretir.

- **Büyük/küçük harf duyarlılığı:** R, harf büyüklüklerine karşı duyarlıdır. Bu nedenle `my_variable`, `MY_VARIABLE`, `My_Variable` ve `mY_VariABle` birbirinden tamamen farklı dört ayrı değişken olarak değerlendirilir.
- **Yasaklı karakterler ve boşluk:** Değişken adlarında boşluk ve özel karakterler (`-`, `+`, `` ` ``, `:`, `=`, `!`, `$`) kullanılamaz. `benim_adim_ahmet` geçerli bir değişken adı olup `22` sonucunu verirken, boşluk içeren `benim adim_ahmet` yazımı doğrudan `Error: unexpected symbol` sözdizimi hatasına yol açar.
- **Rakamla başlamama:** Değişken adları hiçbir zaman bir rakamla başlayamaz.

## 1.4. Temel R Veri Türleri ve `class()` ile Doğrulama

R programlama dilinde bir değişken oluştururken veri türünü açıkça bildirmek zorunlu değildir; ancak bir nesne beklenen veri türünden farklı bir türe sahip olduğunda analiz sürecinde sorunlara yol açabilir. Bu nedenle değişkenlerin bellekte hangi sınıfta saklandığını doğrulamak için **`class()`** fonksiyonu kullanılır.

| Veri Türü | Tanım ve Özellik | Uygulama Föyü Örneği | `PAT-00001` (Gerçek Kayıt) |
| :--- | :--- | :--- | :--- |
| **`numeric`** | Sayılar (bazen *double* olarak da adlandırılır); R sayıları varsayılan olarak kayan noktalı sayı kabul eder | `sure_dk <- 45.5` | `pat1_sure_dk <- 105` |
| **`integer`** | Tam sayılar; R'da sayının sonuna **`L`** harfi eklenerek açıkça belirtilir | `hasta_yasi <- 62L` | `pat1_uzman_sayisi <- 3L` |
| **`character`** | Tırnak içinde yazılan metin değerleri | `triyaj_seviyesi <- "Yuksek"` | `pat1_aciliyet <- "Orta"` |
| **`logical`** | Doğru/yanlış (*Boolean*) mantıksal değerleri (`TRUE` veya `FALSE`) | `memnun_mu <- FALSE` | `pat1_taburcu_mu <- TRUE` |

Bu adımda dikkat edilmesi gereken en önemli ayrıntı, **`105`** gibi ondalık kısmı olmayan bir sayının sonuna `L` eklenmediğinde R tarafından `numeric` olarak atanmasıdır. `integer` sınıfının elde edilmesi için `3L` veya `62L` örneğinde olduğu gibi sayının sonuna açıkça `L` harfi eklenmelidir.

## 1.5. `c()` ile Birleştirme, Tip Dönüşümü ve Bölüm Sonu Değerlendirmesi

Farklı veri türlerindeki nesneler **`c()`** fonksiyonu aracılığıyla tek bir vektör altında birleştirildiğinde üç ayrı örnekte de aynı temel R kuralı gözlemlenmiştir:

- Slayt 37 örneğindeki `all_together <- c(x, y, z, t)` çıktısı `"4" "4" "Hello World" "TRUE"` biçiminde dönmüş ve **`class(all_together)`** sonucu **`"character"`** olmuştur.
- Uygulama föyündeki `ornek_hasta` vektöründe `45.5`, `62L`, `"Yuksek"` ve `FALSE` değerlerinin tamamı tırnak içine alınarak **`"character"`** tipine dönüşmüştür.
- Gerçek veri setimizin ilk hastasına (`PAT-00001`) ait `pat1_kayit` birleştirmesinde de bekleme süresi (`105`), uzman sayısı (`3L`), aciliyet düzeyi (`"Orta"`) ve taburcu bilgisi (`TRUE`) tek bir **`"character"`** vektörüne çevrilmiştir (`"105" "3" "Orta" "TRUE"`).

Bu davranış, **farklı veri türleri `c()` ile birleştirildiğinde tüm elemanların en genel tip olan `character` (metin) tipine dönüştüğünü** göstermektedir. Analiz pratiği açısından bu bulgu, birleştirme veya veri okuma sonrasında `class()` ile tür kontrolü yapmanın sessiz veri tipi hatalarını önlemede temel adım olduğunu ortaya koyar.

Çalışma ortamını kapatırken RStudio'nun *"Save workspace"* uyarısına **`Don't Save`** yanıtını vermek ve yalnızca betik dosyasını **`Ctrl + S`** ile `Modul1/Ders01_Temeller.R` olarak kaydetmek, ilerleyen haftalarda temiz ve tekrarlanabilir bir analiz akışı sürdürülmesini sağlar.
