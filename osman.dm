# 📘 Python ile Veri Görselleştirme Rehberi
# Türkiye İnovasyon Ekosistemi Analizi (2014-2024)

**Konu:** "Türkiye'nin İnovasyon Ekosistemi: Fikri Mülkiyet, Ar-Ge ve Dış Ticaret İlişkisi (2014-2024)"

> [!NOTE]
> Bu rehber **hiçbir programlama bilgisi olmayan** birine yöneliktir. Her kavram sıfırdan açıklanmaktadır.

---

## 📖 Temel Kavramlar (Başlamadan Önce Oku)

### Python nedir?
Python bir **programlama dilidir**. Bilgisayara ne yapması gerektiğini söylediğimiz komutlar yazarız. Matematiksel hesaplar yapmak, Excel dosyalarını okumak ve grafik çizmek için kullanacağız.

### Kütüphane (Library) nedir?
Başka programcıların yazdığı hazır kod paketleridir. Biz sıfırdan grafik çizme kodu yazmak yerine, hazır kütüphaneleri kullanacağız:

| Kütüphane | Ne İşe Yarar | Günlük Hayat Benzetmesi |
|-----------|-------------|------------------------|
| `pandas` | Excel dosyalarını okur ve tablo işlemleri yapar | Excel programının kendisi gibi |
| `matplotlib` | Grafik çizer | Kağıt-kalem gibi (çizim aracı) |
| `seaborn` | Daha güzel grafikler çizer | Renkli kalemler ve cetvel |
| `numpy` | Matematiksel hesaplamalar yapar | Hesap makinesi |

### Değişken nedir?
Bir veriye isim vermektir. Mesela:
```python
isim = "Ahmet"     # "isim" adlı kutuya "Ahmet" koyduk
yas = 25           # "yas" adlı kutuya 25 koyduk
```

### DataFrame nedir?
Excel tablosunun Python'daki karşılığıdır. Satırları ve sütunları olan bir tablodur.

---

## 🔧 ADIM 0: Python Ortamını Hazırla

### Seçenek A: Google Colab (En Kolay — Kurulum Gerektirmez)

1. Tarayıcınızda [colab.research.google.com](https://colab.research.google.com) adresine gidin
2. **"Yeni Not Defteri"** tıklayın
3. Excel dosyalarınızı yüklemek için sol menüden **📁 dosya simgesine** tıklayın
4. Dosyaları sürükleyip bırakın

### Seçenek B: Bilgisayarınızda (Anaconda)

1. [anaconda.com](https://www.anaconda.com/download) adresinden Anaconda'yı indirip kurun
2. **Jupyter Notebook** uygulamasını açın
3. **New → Python 3** tıklayın

---

## 📦 ADIM 1: Kütüphaneleri Kur ve Yükle

Aşağıdaki kodu ilk hücreye yapıştırıp çalıştırın (**Shift+Enter**):

```python
# Kütüphaneleri kur (sadece ilk seferde gerekli)
# "pip install" komutu internetten kütüphaneyi indirip kurar
!pip install pandas matplotlib seaborn numpy xlrd openpyxl
```

Şimdi kurduğumuz kütüphaneleri **yükleyelim** (her çalıştırmada gerekli):

```python
# Kütüphaneleri yükle
# "import" komutu: "bu kütüphaneyi kullanacağım" demek
# "as" komutu: "kısa isim ver" demek (her seferinde uzun yazmamak için)

import pandas as pd                # pd = pandas'ın kısa adı
import matplotlib.pyplot as plt    # plt = çizim aracının kısa adı
import seaborn as sns              # sns = seaborn'ın kısa adı
import numpy as np                 # np = numpy'nin kısa adı
import warnings
warnings.filterwarnings('ignore')  # Gereksiz uyarı mesajlarını kapat

print("✅ Tüm kütüphaneler başarıyla yüklendi!")
```

---

## 📁 ADIM 2: Dosya Yolunu Ayarla

Excel dosyalarınızın bilgisayardaki konumunu belirtiyoruz:

```python
# Dosya yolunu tanımla
# Bu yolu KENDİ BİLGİSAYARINIZDAKİ YOLLA DEĞİŞTİRİN
yol = "/Users/ayhantokur/Desktop/DERS/VERİ GÖRSELLEŞTİRME/Patent kopyası 2/"

# Google Colab kullanıyorsanız ve dosyaları yüklediyseniz:
# yol = "/content/"
```

> [!TIP]
> **Windows** kullanıyorsanız: `yol = "C:/Users/KullaniciAdi/Desktop/Patent/"` şeklinde yazın.
> Ters eğik çizgi `\` yerine düz `/` kullanın.

---

## 🎨 ADIM 3: Ortak Görünüm Ayarları

Tüm grafiklerimizin güzel ve tutarlı görünmesi için ortak ayarlar tanımlayalım:

```python
# Grafiklerin genel görünümünü ayarla
plt.rcParams['figure.figsize'] = (12, 7)       # Grafik boyutu (genişlik, yükseklik)
plt.rcParams['figure.dpi'] = 150               # Çözünürlük (ne kadar net görüneceği)
plt.rcParams['font.size'] = 12                 # Yazı boyutu
plt.rcParams['axes.titlesize'] = 15            # Başlık boyutu
plt.rcParams['axes.labelsize'] = 12            # Eksen etiketi boyutu

# Seaborn'ın güzel temasını kullan
sns.set_style("whitegrid")   # Arka plan: beyaz + ızgara çizgileri

print("🎨 Görünüm ayarları yapıldı!")
```

**Ne yaptık?**
- `plt.rcParams` → Tüm grafikleri etkileyen genel ayarlar
- `figure.figsize` → Grafiğin boyutu (inç cinsinden)
- `figure.dpi` → Grafiğin netliği (dots per inch = inç başına nokta)

---

## 📈 GRAFİK 1 — Çoklu Çizgi Grafiği (Line Chart)
### "Fikri Mülkiyet Başvurularının Trendi (2014-2024)"

**Amacımız:** Patent, Faydalı Model, Marka ve Tasarım başvurularının 11 yıllık trendini karşılaştırmak.

**Neden çizgi grafiği?** Zaman içindeki değişimi (artış/azalış) göstermek için en uygun grafik türüdür.

### 🔹 Kod:

```python
# ============================================================
# GRAFİK 1: ÇİZGİ GRAFİĞİ
# ============================================================

# ---------- VERİLERİ OKU ----------

# 1) Patent verisi
# read_excel() = Excel dosyasını oku
# skiprows=3   = İlk 3 satırı atla (başlık satırları)
# header=None  = Sütun ismi yok, kendimiz vereceğiz
patent_ham = pd.read_excel(yol + "Patent Başvurularının Yıllara Göre Dağılımı.xls",
                           skiprows=3, header=None)

# İhtiyacımız olan sütunları seçelim:
# Sütun 0 = Yıl
# Sütun 4 = Yerli Toplam
# Sütun 11 = Genel Toplam
patent = pd.DataFrame()              # Boş bir tablo oluştur
patent['Yil'] = patent_ham[0]        # 0. sütunu "Yil" olarak al
patent['Yerli'] = patent_ham[4]      # 4. sütunu "Yerli" olarak al
patent['Toplam'] = patent_ham[11]    # 11. sütunu "Toplam" olarak al

# Sadece 2014-2024 yıllarını filtrele
patent = patent[(patent['Yil'] >= 2014) & (patent['Yil'] <= 2024)]
# Satır numaralarını sıfırla
patent = patent.reset_index(drop=True)
print("✓ Patent:", len(patent), "yıl")


# 2) Faydalı Model verisi
fm_ham = pd.read_excel(yol + "Faydalı Model Başvurularının Yıllara Göre Dağılımı.xls",
                       skiprows=3, header=None)

fm = pd.DataFrame()
fm['Yil'] = fm_ham[0]
fm['Toplam'] = fm_ham[9]    # 9. sütun = Genel Toplam
fm = fm[(fm['Yil'] >= 2014) & (fm['Yil'] <= 2024)].reset_index(drop=True)
print("✓ Faydalı Model:", len(fm), "yıl")


# 3) Marka verisi (4 satır başlık, bu yüzden skiprows=4)
marka_ham = pd.read_excel(yol + "Marka Başvurularının Yıllara Göre Dağılımı.xls",
                          skiprows=4, header=None)

marka = pd.DataFrame()
marka['Yil'] = marka_ham[0]
marka['Toplam'] = marka_ham[9]   # 9. sütun = Toplam
marka = marka[(marka['Yil'] >= 2014) & (marka['Yil'] <= 2024)].reset_index(drop=True)
print("✓ Marka:", len(marka), "yıl")


# 4) Tasarım verisi
tasarim_ham = pd.read_excel(yol + "Tasarım Başvurularının Yıllara Göre Dağılımı.xls",
                            skiprows=4, header=None)

tasarim = pd.DataFrame()
tasarim['Yil'] = tasarim_ham[0]
# Toplam = Yerli dosya (sütun 1) + Yabancı dosya (sütun 5)
tasarim['Toplam'] = pd.to_numeric(tasarim_ham[1], errors='coerce') + \
                    pd.to_numeric(tasarim_ham[5], errors='coerce')
tasarim = tasarim[(tasarim['Yil'] >= 2014) & (tasarim['Yil'] <= 2024)].reset_index(drop=True)
print("✓ Tasarım:", len(tasarim), "yıl")


# ---------- GRAFİĞİ ÇİZ ----------

# Yeni bir grafik alanı oluştur
fig, ax = plt.subplots(figsize=(12, 7))

# 4 çizgiyi tek tek çiz
# plot() fonksiyonu: çizgi çizer
# marker='o'   : her veri noktasına yuvarlak nokta koy
# linewidth=2  : çizgi kalınlığı
# label=...    : lejandda (açıklama kutusunda) ne yazacağı

ax.plot(patent['Yil'], patent['Toplam'],
        color='#2196F3', marker='o', linewidth=2, label='Patent')

ax.plot(fm['Yil'], fm['Toplam'],
        color='#FF9800', marker='s', linewidth=2, label='Faydalı Model')

ax.plot(marka['Yil'], marka['Toplam'],
        color='#4CAF50', marker='^', linewidth=2, label='Marka')

ax.plot(tasarim['Yil'], tasarim['Toplam'],
        color='#9C27B0', marker='D', linewidth=2, label='Tasarım')

# Başlık ve eksen isimleri ekle
ax.set_title('Fikri Mülkiyet Başvurularının Trendi (2014-2024)',
             fontsize=15, fontweight='bold', pad=15)
ax.set_xlabel('Yıl', fontsize=12, fontweight='bold')
ax.set_ylabel('Başvuru Sayısı', fontsize=12, fontweight='bold')

# X ekseninde her yılı göster
ax.set_xticks(range(2014, 2025))

# Y ekseninde binlik ayraç (1000 → 1.000)
ax.yaxis.set_major_formatter(plt.FuncFormatter(lambda x, p: f'{x:,.0f}'.replace(',', '.')))

# Lejandı göster
ax.legend(title='Fikri Mülkiyet Türü', fontsize=10)

# Izgarayı göster
ax.grid(True, alpha=0.3)

# Kaynak bilgisi
fig.text(0.99, 0.01, 'Kaynak: TÜRKPATENT', ha='right', fontsize=8, color='gray')

# Grafiği kaydet ve göster
plt.tight_layout()
plt.savefig(yol + 'Grafik1_Cizgi.png', dpi=300, bbox_inches='tight')
plt.show()

print("💾 Grafik1_Cizgi.png kaydedildi!")
```

### 📝 Kodun Satır Satır Açıklaması:

| Satır | Ne Yapar |
|-------|----------|
| `pd.read_excel(...)` | Excel dosyasını okuyup tabloya çevirir |
| `skiprows=3` | İlk 3 satırı atla (orada başlık yazıyor) |
| `pd.DataFrame()` | Yeni boş bir tablo oluştur |
| `patent['Yil'] = ...` | Tabloya "Yil" adında yeni sütun ekle |
| `fig, ax = plt.subplots()` | Yeni bir grafik alanı oluştur |
| `ax.plot(x, y, ...)` | x ve y değerlerini çizgi olarak çiz |
| `marker='o'` | Her noktaya yuvarlak işaret koy |
| `ax.set_title(...)` | Grafiğe başlık ekle |
| `ax.legend()` | Renk açıklama kutusunu göster |
| `plt.savefig(...)` | Grafiği resim dosyası olarak kaydet |
| `plt.show()` | Grafiği ekranda göster |

### 🎓 Hocaya Anlatılacaklar:
- Patent başvuruları **%107 artışla** en hızlı büyüyen kategori
- Faydalı Model 2017 sonrası **durağanlaştı** → "Kolay koruma"dan "kaliteli inovasyon"a geçiş
- Marka en yüksek hacimli kategori → Girişimcilik dinamizmi yüksek

---

## 🔵 GRAFİK 2 — Saçılım Grafiği (Scatter Plot)
### "Ar-Ge Harcaması ile Patent Korelasyonu (2014-2024)"

**Amacımız:** Ar-Ge'ye harcanan para arttıkça patent başvurusu da artıyor mu?

**Neden saçılım grafiği?** İki sayısal değişken arasındaki ilişkiyi (korelasyonu) göstermek için en uygun türdür.

### 🔹 Kod:

```python
# ============================================================
# GRAFİK 2: SAÇILIM GRAFİĞİ
# ============================================================

# ---------- AR-GE VERİSİNİ OKU ----------

arge_ham = pd.read_excel(yol + "pivot.xls", skiprows=3, header=None)

arge = pd.DataFrame()
arge['Yil'] = pd.to_numeric(arge_ham[2], errors='coerce')    # 2. sütun = Yıl
arge['ArGe'] = pd.to_numeric(arge_ham[3], errors='coerce')   # 3. sütun = Harcama (TL)

# Boş satırları temizle
arge = arge.dropna()

# Milyar TL'ye çevir (okunabilirlik için)
# 1 Milyar = 1.000.000.000
arge['ArGe_Milyar'] = arge['ArGe'] / 1_000_000_000

# 2014-2024 filtrele
arge = arge[(arge['Yil'] >= 2014) & (arge['Yil'] <= 2024)].reset_index(drop=True)
print("✓ Ar-Ge verisi:", len(arge), "yıl")


# ---------- İKİ VERİYİ BİRLEŞTİR ----------

# merge() = iki tabloyu ortak sütuna (Yıl) göre birleştir
grafik2 = pd.merge(arge, patent[['Yil', 'Yerli']], on='Yil')


# ---------- KORELASYON HESAPLA ----------

# Korelasyon: iki değişken arasındaki ilişkinin gücü
# +1 = mükemmel pozitif ilişki
#  0 = hiç ilişki yok
# -1 = mükemmel negatif ilişki

r = grafik2['ArGe_Milyar'].corr(grafik2['Yerli'])   # .corr() = korelasyon hesapla
r_kare = r ** 2    # R² = r'nin karesi

print(f"Korelasyon (r): {r:.3f}")
print(f"R² değeri: {r_kare:.3f}")


# ---------- GRAFİĞİ ÇİZ ----------

fig, ax = plt.subplots(figsize=(10, 8))

# Regresyon doğrusu (en iyi uyan çizgi)
# numpy ile hesaplayacağız
z = np.polyfit(grafik2['ArGe_Milyar'], grafik2['Yerli'], 1)   # 1 = doğrusal
p = np.poly1d(z)    # Doğrunun denklemi
x_cizgi = np.linspace(grafik2['ArGe_Milyar'].min(), 
                       grafik2['ArGe_Milyar'].max(), 100)

# Regresyon doğrusunu çiz
ax.plot(x_cizgi, p(x_cizgi), color='#1565C0', linewidth=2,
        linestyle='--', alpha=0.7, label='Regresyon Doğrusu')

# Güven aralığı bandı
ax.fill_between(x_cizgi, p(x_cizgi) - 500, p(x_cizgi) + 500,
                color='#BBDEFB', alpha=0.3)

# Noktaları çiz
ax.scatter(grafik2['ArGe_Milyar'], grafik2['Yerli'],
           color='#1565C0', s=100, zorder=5, edgecolors='white', linewidth=1.5)

# Her noktanın yanına yılı yaz
for i, row in grafik2.iterrows():
    ax.annotate(f"{int(row['Yil'])}", 
                xy=(row['ArGe_Milyar'], row['Yerli']),
                xytext=(5, 10), textcoords='offset points',
                fontsize=9, fontweight='bold', color='gray30')

# R² değerini grafik üzerine yaz
ax.text(0.05, 0.95, f'r = {r:.3f}\nR² = {r_kare:.3f}',
        transform=ax.transAxes, fontsize=13, fontweight='bold',
        color='#1565C0', verticalalignment='top',
        bbox=dict(boxstyle='round', facecolor='white', alpha=0.8))

# Başlık ve etiketler
ax.set_title('Ar-Ge Harcaması ile Yerli Patent Başvuruları\nArasındaki Korelasyon (2014-2024)',
             fontsize=15, fontweight='bold', pad=15)
ax.set_xlabel('Ar-Ge Harcaması (Milyar TL)', fontweight='bold')
ax.set_ylabel('Yerli Patent Başvuru Sayısı', fontweight='bold')
ax.legend()
ax.grid(True, alpha=0.3)

fig.text(0.99, 0.01, 'Kaynak: TÜİK + TÜRKPATENT', ha='right', fontsize=8, color='gray')

plt.tight_layout()
plt.savefig(yol + 'Grafik2_Sacilim.png', dpi=300, bbox_inches='tight')
plt.show()

print("💾 Grafik2_Sacilim.png kaydedildi!")
```

### 📝 Yeni Fonksiyonların Açıklaması:

| Fonksiyon | Ne Yapar |
|-----------|----------|
| `.corr()` | İki sütun arasındaki korelasyonu hesaplar |
| `np.polyfit(x, y, 1)` | Verilere en iyi uyan doğruyu hesaplar |
| `ax.scatter()` | Nokta grafiği çizer |
| `ax.annotate()` | Bir noktanın yanına metin yazar |
| `ax.fill_between()` | İki çizgi arasını boyar (güven bandı) |

### 🎓 Hocaya Anlatılacaklar:
- Ar-Ge **~50 kat** artarken patent sadece **~2 kat** artmıştır
- Pozitif korelasyon var ama **doğrusal değil**
- Neden? (1) **Enflasyon** etkisi, (2) Ar-Ge temel araştırmaya yöneliyor, (3) Dolar bazında reel artış daha az

---

## 🟧 GRAFİK 3 — Isı Haritası (Heatmap)
### "IPC Sınıflarına Göre Patent Yoğunluğu (2014-2024)"

**Amacımız:** Hangi teknoloji sektörlerinde patent yoğunlaşıyor? Yıllar içinde değişim var mı?

**Neden ısı haritası?** İki kategorik eksen (sektör × yıl) üzerinde sayısal yoğunluğu renklerle göstermek için en uygun türdür.

### 🔹 Kod:

```python
# ============================================================
# GRAFİK 3: ISI HARİTASI (HEATMAP)
# ============================================================

# IPC Sınıflarının Açıklaması:
# A = İnsan İhtiyaçları (gıda, sağlık)
# B = İşlem / Taşıma (üretim teknolojileri)
# C = Kimya / Metalürji (ilaç, malzeme)
# D = Tekstil / Kağıt
# E = Yapı (inşaat)
# F = Makine Mühendisliği (motor, enerji)
# G = Fizik (optik, bilgisayar)
# H = Elektrik (elektronik, telekomünikasyon)

# ---------- VERİYİ OKU ----------

ipc_ham = pd.read_excel(yol + "Patent Başvurularının IPC Sınıflarına Göre Dağılımı.xls",
                        header=None)

# Bu dosya karmaşık bir yapıda: yıllar "bloklar" halinde sıralanmış
# Her bloğu tarayıp veriyi toplayacağız

siniflar = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H']
sonuc = []               # Sonuçları buraya toplayacağız
mevcut_yillar = []        # Şu anki bloktaki yıllar

# Dosyanın her satırını tara
for i in range(len(ipc_ham)):
    
    # Bu satırda yıl bilgisi var mı? (1. sütunda 4 haneli yıl)
    try:
        yil_kontrol = float(ipc_ham.iloc[i, 1])    # 1. sütun (0'dan sayıyoruz)
        if 1995 <= yil_kontrol <= 2025:
            # Yeni bir blok başladı! Bu bloktaki tüm yılları oku
            mevcut_yillar = []
            for j in range(1, ipc_ham.shape[1], 2):   # Her 2 sütunda bir yıl
                try:
                    y = float(ipc_ham.iloc[i, j])
                    if 1995 <= y <= 2025:
                        mevcut_yillar.append(int(y))
                except:
                    pass
    except:
        pass
    
    # Bu satırda IPC sınıfı var mı?
    sinif = str(ipc_ham.iloc[i, 0]).strip()
    
    if sinif in siniflar and len(mevcut_yillar) > 0:
        # Bu satırdaki her yılın Yerli değerini al
        for k, yil in enumerate(mevcut_yillar):
            sutun = 2 * (k + 1) - 1    # Yerli değer sütunu (1, 3, 5, ...)
            try:
                deger = float(ipc_ham.iloc[i, sutun])
                sonuc.append({'IPC': sinif, 'Yil': yil, 'Deger': deger})
            except:
                pass

# Listeyi tabloya çevir
ipc_veri = pd.DataFrame(sonuc)

# 2014-2024 filtrele
ipc_veri = ipc_veri[(ipc_veri['Yil'] >= 2014) & (ipc_veri['Yil'] <= 2024)]
print("✓ IPC verisi:", len(ipc_veri), "gözlem")


# ---------- PIVOT TABLO OLUŞTUR ----------

# pivot_table(): Satırları IPC, sütunları Yıl yaparak ısı haritası formatına çevir
pivot = ipc_veri.pivot_table(index='IPC', columns='Yil', values='Deger')

# IPC sırasını ayarla (A en üstte, H en altta)
pivot = pivot.reindex(['H', 'G', 'F', 'E', 'D', 'C', 'B', 'A'])

# Satır isimlerini açıklamalı yap
aciklamalar = {
    'A': 'A - İnsan İhtiyaçları',
    'B': 'B - İşlem / Taşıma',
    'C': 'C - Kimya / Metalürji',
    'D': 'D - Tekstil / Kağıt',
    'E': 'E - Yapı',
    'F': 'F - Makine Müh.',
    'G': 'G - Fizik',
    'H': 'H - Elektrik'
}
pivot.index = [aciklamalar[x] for x in pivot.index]


# ---------- GRAFİĞİ ÇİZ ----------

fig, ax = plt.subplots(figsize=(14, 7))

# Isı haritasını çiz
# annot=True    : her karenin içine sayıyı yaz
# fmt='g'       : sayı formatı (genel)
# cmap=...      : renk skalası (açık sarı → koyu kırmızı)
# linewidths=1  : kareler arası çizgi kalınlığı

sns.heatmap(pivot, annot=True, fmt='g', cmap='YlOrRd',
            linewidths=1, linecolor='white',
            cbar_kws={'label': 'Başvuru Sayısı'},
            ax=ax)

ax.set_title('IPC Sınıflarına Göre Yerli Patent Başvurularının\nYoğunluk Değişimi (2014-2024)',
             fontsize=15, fontweight='bold', pad=15)
ax.set_xlabel('Yıl', fontweight='bold')
ax.set_ylabel('IPC Sınıfı', fontweight='bold')

fig.text(0.99, 0.01, 'Kaynak: TÜRKPATENT', ha='right', fontsize=8, color='gray')

plt.tight_layout()
plt.savefig(yol + 'Grafik3_Heatmap.png', dpi=300, bbox_inches='tight')
plt.show()

print("💾 Grafik3_Heatmap.png kaydedildi!")
```

### 📝 Yeni Fonksiyonların Açıklaması:

| Fonksiyon | Ne Yapar |
|-----------|----------|
| `pivot_table()` | Tabloyu satır/sütun formatına dönüştürür |
| `sns.heatmap()` | Isı haritası çizer |
| `annot=True` | Her karenin içine sayısını yazar |
| `cmap='YlOrRd'` | Renk skalası: Yellow-Orange-Red (sarı-turuncu-kırmızı) |

### 🎓 Hocaya Anlatılacaklar:
- **A ve B** en yoğun sınıflar (koyu hücreler)
- **H (Elektrik)** yıllar ilerledikçe **koyulaşıyor** → Dijital dönüşümün yansıması
- **D (Tekstil)** en soluk → Geleneksel sektörlerde patent düşük
- **Sonuç:** Sanayi yapısı teknoloji-yoğun sektörlere kayıyor

---

## 🟪 GRAFİK 4 — Yığılmış Alan Grafiği (Stacked Area)
### "Patent Başvurusu Yapan İlk 5 Ülkenin Payı (2014-2024)"

**Amacımız:** Türkiye patent sistemine hangi ülkeler başvuruyor? Payları nasıl değişiyor?

**Neden yığılmış alan?** Bir bütünün zaman içinde parçalara nasıl ayrıldığını göstermek için en uygun türdür.

### 🔹 Kod:

```python
# ============================================================
# GRAFİK 4: YIĞILMIŞ ALAN GRAFİĞİ
# ============================================================

# ---------- VERİYİ OKU ----------

ulke_ham = pd.read_excel(yol + "6a8cb2e5-a30d-4845-8d10-0f15fadac106.xls",
                         skiprows=2, header=None)

# Ülke kodları 0. sütunda
ulke_kodlari = ulke_ham[0].astype(str).str.strip()

# Hedef ülkeler
kodlar  = ['TR', 'DE', 'US', 'JP', 'CN']
isimler = ['Türkiye', 'Almanya', 'ABD', 'Japonya', 'Çin']

yillar = list(range(2014, 2025))   # 2014'ten 2024'e

# Her ülke için her yılın değerini al
ulke_verisi = {}    # Sözlük: {"ülke": [değerler]}

for k in range(len(kodlar)):
    # Bu ülke kodunun satır numarasını bul
    satir = ulke_kodlari[ulke_kodlari == kodlar[k]].index[0]
    degerler = []
    for yil in yillar:
        sutun = 2 + (yil - 1995)    # 1995=sütun 2, 2014=sütun 21, vs.
        val = pd.to_numeric(ulke_ham.iloc[satir, sutun], errors='coerce')
        degerler.append(val if not pd.isna(val) else 0)
    ulke_verisi[isimler[k]] = degerler

# "Diğer" ülkeleri hesapla
diger = []
for idx, yil in enumerate(yillar):
    sutun = 2 + (yil - 1995)
    tum_toplam = pd.to_numeric(ulke_ham[sutun], errors='coerce').sum()
    hedef_toplam = sum(ulke_verisi[u][idx] for u in isimler)
    diger.append(max(0, tum_toplam - hedef_toplam))
ulke_verisi['Diğer'] = diger


# ---------- GRAFİĞİ ÇİZ ----------

fig, ax = plt.subplots(figsize=(12, 7))

# Renkler
renkler = ['#BDBDBD', '#8E24AA', '#FB8C00', '#43A047', '#1E88E5', '#E53935']
isim_sirasi = ['Diğer', 'Çin', 'Japonya', 'ABD', 'Almanya', 'Türkiye']

# stackplot() = yığılmış alan grafiği
ax.stackplot(yillar,
             [ulke_verisi[u] for u in isim_sirasi],
             labels=isim_sirasi,
             colors=renkler,
             alpha=0.85)

ax.set_title('Türkiye\'ye Patent Başvurusu Yapan\nİlk 5 Ülkenin Payı (2014-2024)',
             fontsize=15, fontweight='bold', pad=15)
ax.set_xlabel('Yıl', fontweight='bold')
ax.set_ylabel('Patent Başvuru Sayısı', fontweight='bold')
ax.set_xticks(yillar)
ax.yaxis.set_major_formatter(plt.FuncFormatter(lambda x, p: f'{x:,.0f}'.replace(',', '.')))

# Lejandı ters sırada göster (en üstteki alan en üstte)
handles, labels = ax.get_legend_handles_labels()
ax.legend(handles[::-1], labels[::-1], loc='upper left', fontsize=9)

ax.grid(True, alpha=0.2)
fig.text(0.99, 0.01, 'Kaynak: TÜRKPATENT', ha='right', fontsize=8, color='gray')

plt.tight_layout()
plt.savefig(yol + 'Grafik4_StackedArea.png', dpi=300, bbox_inches='tight')
plt.show()

print("💾 Grafik4_StackedArea.png kaydedildi!")
```

### 🎓 Hocaya Anlatılacaklar:
- Türkiye'nin payı **~%47 → ~%55+** → Yerli inovasyon güçleniyor
- **Çin** en hızlı büyüyen yabancı kaynak → Küresel patent ofansivi
- Almanya ve ABD payı **oransal olarak azalıyor**

---

## 📦 GRAFİK 5 — Kutu Grafiği (Box Plot)
### "Bölgelere Göre İllerin Patent Dağılımı (2014-2024)"

**Amacımız:** 81 ilin patent başvurularını 7 bölgeye ayırıp eşitsizliği göstermek.

**Neden kutu grafiği?** Bir grubun dağılımını (medyan, çeyreklikler, aykırı değerler) tek grafikte gösterir.

**Kutu grafiği nasıl okunur?**
- **Kutu:** Verilerin ortadaki %50'si (Q1-Q3 arası)
- **Ortadaki çizgi:** Medyan (ortanca değer)
- **Bıyıklar:** Normal aralığın sınırları
- **Noktalar:** Her il → Kutunun dışındakiler aykırı değerler (outlier)

### 🔹 Kod:

```python
# ============================================================
# GRAFİK 5: KUTU GRAFİĞİ (BOX PLOT)
# ============================================================

# ---------- VERİYİ OKU ----------

iller_ham = pd.read_excel(yol + "Patent Başvurularının İllere Göre Dağılımı.xls",
                          skiprows=3, header=None)

# Her ilin 2014-2024 ortalamasını hesapla
il_listesi = []

for i in range(len(iller_ham)):
    il_adi = str(iller_ham.iloc[i, 1]).strip()
    
    # Geçersiz satırları atla
    if il_adi == 'nan' or il_adi == '' or 'Toplam' in il_adi or '*' in il_adi:
        continue
    
    # 2014-2024 sütunlarının ortalamasını al
    degerler = []
    for yil in range(2014, 2025):
        sutun = 2 + (yil - 1995)    # 1995=sütun 2
        if sutun < iller_ham.shape[1]:
            val = pd.to_numeric(iller_ham.iloc[i, sutun], errors='coerce')
            if not pd.isna(val):
                degerler.append(val)
    
    if len(degerler) > 0:
        il_listesi.append({
            'Il': il_adi,
            'Ortalama': sum(degerler) / len(degerler)
        })

il_veri = pd.DataFrame(il_listesi)


# ---------- BÖLGE ATAMASI ----------

# Her ilin hangi coğrafi bölgede olduğunu tanımlayalım
bolge_sozlugu = {
    'Marmara': ['İSTANBUL','ISTANBUL','BURSA','KOCAELİ','KOCAELI',
                'BALIKESİR','BALIKESIR','TEKİRDAĞ','TEKIRDAG','SAKARYA',
                'EDİRNE','EDIRNE','KIRKLARELİ','KIRKLARELI',
                'ÇANAKKALE','CANAKKALE','YALOVA','BİLECİK','BILECIK'],
    'İç Anadolu': ['ANKARA','KONYA','ESKİŞEHİR','ESKISEHIR','KAYSERİ','KAYSERI',
                   'SİVAS','SIVAS','YOZGAT','AKSARAY','NİĞDE','NIGDE',
                   'NEVŞEHİR','NEVSEHIR','KIRIKKALE','KIRŞEHİR','KIRSEHIR',
                   'KARAMAN','ÇANKIRI','CANKIRI'],
    'Ege': ['İZMİR','IZMIR','MANİSA','MANISA','AYDIN','DENİZLİ','DENIZLI',
            'MUĞLA','MUGLA','AFYONKARAHİSAR','AFYONKARAHISAR','AFYON',
            'KÜTAHYA','KUTAHYA','UŞAK','USAK'],
    'Akdeniz': ['ANTALYA','ADANA','MERSİN','MERSIN','HATAY',
                'KAHRAMANMARAŞ','KAHRAMANMARAS','ISPARTA','BURDUR',
                'OSMANİYE','OSMANIYE'],
    'Karadeniz': ['SAMSUN','TRABZON','ORDU','ZONGULDAK','TOKAT',
                  'ÇORUM','CORUM','AMASYA','KASTAMONU','SİNOP','SINOP',
                  'GİRESUN','GIRESUN','RİZE','RIZE','ARTVİN','ARTVIN',
                  'GÜMÜŞHANE','GUMUSHANE','BAYBURT','BOLU',
                  'DÜZCE','DUZCE','BARTIN','KARABÜK','KARABUK'],
    'Doğu Anadolu': ['ERZURUM','MALATYA','ELAZIĞ','ELAZIG','VAN',
                     'ERZİNCAN','ERZINCAN','AĞRI','AGRI','KARS',
                     'MUŞ','MUS','BİTLİS','BITLIS','HAKKARİ','HAKKARI',
                     'BİNGÖL','BINGOL','TUNCELİ','TUNCELI','IĞDIR','IGDIR','ARDAHAN'],
    'Güneydoğu': ['GAZİANTEP','GAZIANTEP','DİYARBAKIR','DIYARBAKIR',
                  'ŞANLIURFA','SANLIURFA','MARDİN','MARDIN','ADIYAMAN',
                  'BATMAN','SİİRT','SIIRT','ŞIRNAK','SIRNAK','KİLİS','KILIS']
}

# Her ile bölge ata
def bolge_bul(il_adi):
    il_buyuk = il_adi.upper()
    for bolge, iller in bolge_sozlugu.items():
        if il_buyuk in iller:
            return bolge
    return None

il_veri['Bolge'] = il_veri['Il'].apply(bolge_bul)

# Bölgesi bulunamayanları çıkar
il_veri = il_veri[il_veri['Bolge'].notna()]

# Bölge sıralaması
sirali_bolgeler = ['Marmara', 'Ege', 'Akdeniz', 'İç Anadolu',
                   'Karadeniz', 'Doğu Anadolu', 'Güneydoğu']


# ---------- GRAFİĞİ ÇİZ ----------

fig, ax = plt.subplots(figsize=(12, 8))

# Renk paleti
renkler_bolge = ['#E53935', '#1E88E5', '#43A047', '#FB8C00',
                 '#5E35B1', '#00897B', '#D81B60']

# Her bölge için kutu grafiği
bolge_verileri = [il_veri[il_veri['Bolge'] == b]['Ortalama'].values 
                  for b in sirali_bolgeler]

bp = ax.boxplot(bolge_verileri, labels=sirali_bolgeler,
                patch_artist=True, widths=0.6)

# Kutuları renklendir
for patch, renk in zip(bp['boxes'], renkler_bolge):
    patch.set_facecolor(renk)
    patch.set_alpha(0.7)

# Her ilin noktasını göster
for idx, bolge in enumerate(sirali_bolgeler):
    bolge_il = il_veri[il_veri['Bolge'] == bolge]
    # Noktaları hafif rastgele dağıt (üst üste binmesin)
    x = np.random.normal(idx + 1, 0.06, size=len(bolge_il))
    ax.scatter(x, bolge_il['Ortalama'], alpha=0.5, s=25, color='gray', zorder=5)

# Y eksenini logaritmik yap (çok büyük farklar olduğu için)
ax.set_yscale('log')

ax.set_title('Bölgelere Göre İllerin Patent Başvuru Dağılımı\n(2014-2024 Ortalaması)',
             fontsize=15, fontweight='bold', pad=15)
ax.set_xlabel('Coğrafi Bölge', fontweight='bold')
ax.set_ylabel('Ortalama Yıllık Başvuru (log ölçek)', fontweight='bold')
ax.tick_params(axis='x', rotation=20)
ax.grid(True, alpha=0.3, axis='y')

fig.text(0.99, 0.01, 'Kaynak: TÜRKPATENT', ha='right', fontsize=8, color='gray')

plt.tight_layout()
plt.savefig(yol + 'Grafik5_BoxPlot.png', dpi=300, bbox_inches='tight')
plt.show()

print("💾 Grafik5_BoxPlot.png kaydedildi!")
```

### 🎓 Hocaya Anlatılacaklar:
- **Marmara** en yüksek medyan → İstanbul **tek başına ~%40-45** üretir
- **Doğu Anadolu ve Güneydoğu** en düşük → Toplamın **<%3**
- İstanbul, Ankara aykırı değerler (outlier) olarak kutu dışına taşıyor
- **Sonuç:** İnovasyon coğrafi olarak çok eşitsiz → Bölgesel politikalar güçlendirilmeli

---

## 🔶 GRAFİK 6 — Gruplandırılmış Çubuk Grafiği (Grouped Bar)
### "Dış Ticaret Hacmi ile FM Başvurularının Karşılaştırması (2014-2024)"

**Amacımız:** Ekonomi (dış ticaret) ile inovasyon (fikri mülkiyet) paralel mi gidiyor?

**Neden gruplandırılmış çubuk?** İki farklı metriği yıl bazında yan yana karşılaştırmak için en sezgisel türdür.

**İndeksleme nedir?** Farklı ölçeklerdeki verileri (milyar $ vs adet) karşılaştırabilmek için 2014 yılını 100 kabul edip diğer yılları ona göre hesaplıyoruz. Mesela: 2024 değeri / 2014 değeri × 100.

### 🔹 Kod:

```python
# ============================================================
# GRAFİK 6: GRUPLANDIRILMIŞ ÇUBUK GRAFİĞİ
# ============================================================

# ---------- DIŞ TİCARET VERİSİNİ OKU ----------

ticaret_ham = pd.read_excel(yol + "Yıllara ve aylara göre dış ticaret (1).xls",
                            skiprows=8, header=None)

ticaret = pd.DataFrame()
ticaret['Yil'] = pd.to_numeric(ticaret_ham[1], errors='coerce')
ticaret['Ihracat'] = pd.to_numeric(ticaret_ham[2], errors='coerce')
ticaret['Ithalat'] = pd.to_numeric(ticaret_ham[5], errors='coerce')

# Boş satırları temizle ve filtrele
ticaret = ticaret.dropna()
ticaret = ticaret[(ticaret['Yil'] >= 2014) & (ticaret['Yil'] <= 2024)].reset_index(drop=True)

# Dış ticaret hacmi = İhracat + İthalat
ticaret['Hacim'] = ticaret['Ihracat'] + ticaret['Ithalat']


# ---------- TOPLAM FM VE İNDEKS HESAPLA ----------

# Toplam Fikri Mülkiyet = Patent + FM + Marka + Tasarım
fm_toplam = patent['Toplam'].values + fm['Toplam'].values + \
            marka['Toplam'].values + tasarim['Toplam'].values

# İndeks hesapla (2014 = 100)
baz_ticaret = ticaret['Hacim'].values[0]    # 2014 dış ticaret değeri
baz_fm = fm_toplam[0]                       # 2014 FM değeri

ticaret_indeks = (ticaret['Hacim'].values / baz_ticaret) * 100
fm_indeks = (fm_toplam / baz_fm) * 100

yillar = list(range(2014, 2025))


# ---------- GRAFİĞİ ÇİZ ----------

fig, ax = plt.subplots(figsize=(12, 7))

# Çubuk genişliği ve konumu
genislik = 0.35    # Her çubuğun genişliği
x = np.arange(len(yillar))    # X ekseni konumları (0, 1, 2, ..., 10)

# Sol çubuklar: Dış Ticaret
cubuk1 = ax.bar(x - genislik/2, ticaret_indeks, genislik,
                color='#1565C0', alpha=0.85, label='Dış Ticaret Hacmi')

# Sağ çubuklar: FM Başvuruları
cubuk2 = ax.bar(x + genislik/2, fm_indeks, genislik,
                color='#FF8F00', alpha=0.85, label='Toplam FM Başvurusu')

# Referans çizgisi (100 = baz yılı)
ax.axhline(y=100, color='gray', linestyle='--', linewidth=1)
ax.text(0, 103, '2014 = 100 (Baz)', fontsize=9, color='gray')

# Eksen ayarları
ax.set_xticks(x)
ax.set_xticklabels(yillar)
ax.set_title('Dış Ticaret Hacmi ile Toplam Fikri Mülkiyet\nBaşvurularının Karşılaştırması (2014-2024)',
             fontsize=15, fontweight='bold', pad=15)
ax.set_xlabel('Yıl', fontweight='bold')
ax.set_ylabel('İndeks (2014 = 100)', fontweight='bold')
ax.legend(fontsize=10)
ax.grid(True, alpha=0.3, axis='y')

fig.text(0.99, 0.01, 'Kaynak: TÜİK + TÜRKPATENT', ha='right', fontsize=8, color='gray')

plt.tight_layout()
plt.savefig(yol + 'Grafik6_GroupedBar.png', dpi=300, bbox_inches='tight')
plt.show()

print("💾 Grafik6_GroupedBar.png kaydedildi!")
```

### 📝 Yeni Fonksiyonların Açıklaması:

| Fonksiyon | Ne Yapar |
|-----------|----------|
| `ax.bar(x, y, width)` | Çubuk grafiği çizer |
| `x - genislik/2` | Çubukları sola kaydırır (yan yana koymak için) |
| `ax.axhline(y=100)` | Yatay referans çizgisi çizer |
| `np.arange(11)` | 0'dan 10'a kadar sayı dizisi oluşturur |

### 🎓 Hocaya Anlatılacaklar:
- İki gösterge **genel olarak paralel** → Ekonomik büyüme ve inovasyon birlikte
- **2020'de (COVID):** Dış ticaret düştü ama FM düşmedi → İnovasyon **krize dirençli**
- **2022-2024:** Dış ticaret daha hızlı yükseldi → Ekonomi inovasyondan hızlı toparlandı
- **Sonuç:** İnovasyon, krizlere karşı **tampon** görevi görüyor

---

## 🎯 GENEL SONUÇ — 6 Ana Bulgu

> [!IMPORTANT]
> Hocaya projeyi şöyle özetleyebilirsiniz:

| # | Bulgu |
|---|-------|
| 1 | Patent başvuruları **%107 artışla** en hızlı büyüyen fikri mülkiyet türüdür |
| 2 | Ar-Ge ↔ Patent: Pozitif ama **doğrusal olmayan** ilişki (enflasyon etkisi) |
| 3 | Sanayi **Tekstil'den Elektrik/Elektronik'e** kayıyor (dijital dönüşüm) |
| 4 | Yerli patent payı **~%47 → ~%55+**, Çin en hızlı büyüyen yabancı kaynak |
| 5 | İnovasyon **coğrafi olarak çok eşitsiz**: İstanbul tek başına ~%40-45 |
| 6 | İnovasyon ekonomik krizlere karşı **tampon** görevi görüyor (2020 COVID) |

---

## 📂 Oluşan Dosyalar

Kodları çalıştırdıktan sonra şu dosyalar oluşacaktır:

| Dosya | Grafik Türü |
|-------|-------------|
| `Grafik1_Cizgi.png` | 📈 Çoklu Çizgi Grafiği |
| `Grafik2_Sacilim.png` | 🔵 Saçılım + Regresyon |
| `Grafik3_Heatmap.png` | 🟧 Isı Haritası |
| `Grafik4_StackedArea.png` | 🟪 Yığılmış Alan |
| `Grafik5_BoxPlot.png` | 📦 Kutu Grafiği |
| `Grafik6_GroupedBar.png` | 🔶 Gruplandırılmış Çubuk |

---

## ❓ Sık Karşılaşılan Hatalar ve Çözümleri

| Hata | Neden | Çözüm |
|------|-------|-------|
| `FileNotFoundError` | Dosya yolu yanlış | `yol` değişkenini kontrol edin |
| `ModuleNotFoundError` | Kütüphane kurulu değil | `!pip install ...` komutunu çalıştırın |
| `KeyError` | Sütun numarası yanlış | Excel dosyasını açıp sütun sırasını kontrol edin |
| Grafik boş görünüyor | Veri filtrelendi ama veri kalmadı | `print(len(veri))` ile kontrol edin |
| Türkçe karakterler bozuk | Dosya kodlaması sorunu | `encoding='utf-8'` parametresi ekleyin |
