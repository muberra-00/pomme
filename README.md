<div align="center">

<img src="ekran_goruntuleri/menu.png" alt="Pomme ana menüsü" width="720">

# Pomme

**Elmaların, kirpilerin ve küçük bir orman sakininin 2D platform macerası**

Godot 4.7.2 · GDScript · MC Studios

[Oyunu itch.io'da oyna](https://muberra-00.itch.io/pomme)

</div>

## İçindekiler

1. [Proje Hakkında](#proje-hakkında)
2. [Oynanış](#oynanış)
3. [Kontroller](#kontroller)
4. [Özellikler](#özellikler)
5. [Ekran Görüntüleri](#ekran-görüntüleri)
6. [Kurulum ve Çalıştırma](#kurulum-ve-çalıştırma)
7. [Teknolojiler](#teknolojiler)
8. [Kaynaklar ve Krediler](#kaynaklar-ve-krediler)

## Proje Hakkında

**Pomme**, masalsı bir ormanda geçen, yandan görünümlü bir 2D platform oyunudur. Oyuncu, kırmızı şapkası ve elma desenli kıyafetiyle tanınan küçük bir orman sakinini yönetir.

Bir zamanlar ormanın her köşesinde yetişen sihirli elmalar doğaya canlılık verirdi. Elmalar kaybolup dağılınca ormanın enerjisi de azalmaya başladı. Karakterimiz ağaçtan düşen bir elmayı bulduğunda, onu gözüne kestiren tek kişinin kendisi olmadığını fark eder: öfkeli bir kirpi peşine düşer ve macera başlar.

Oyunun temel fikri, sıcak ve sakin bir görsel dünyayı zamanlamaya dayalı platform bölümleriyle birleştirmektir. Oyun dört bölümden oluşur. Hikâye, bölümlerin başında ve sonunda çizgi roman biçimindeki altışar kareyle anlatılır.

| | |
|---|---|
| **Tür** | 2D platform |
| **Kamera** | Yandan görünüm |
| **Görsel stil** | Pastel ve kuru boya dokulu illüstrasyonlar |
| **Bölüm sayısı** | 4 |
| **Geliştiren** | Müberra Çomoğlu (MC Studios) |
| **Ders** | Oyun Programlama, İstanbul Medipol Üniversitesi, 2026 Güz |

## Oynanış

### Amaç

Her bölümde elmaları toplamak, tuzaklardan kaçınmak ve bölüm sonundaki kapıya ulaşmak. Üçüncü ve dördüncü bölümde kapı, bölümdeki kirpi yenilmeden açılmaz.

### Oyun döngüsü

```mermaid
flowchart LR
    A[Bölüme başla] --> B[Platformları aş, elmaları topla]
    B --> C{Tuzağa ya da kirpiye değdin mi?}
    C -- Evet --> A
    C -- Hayır --> D[Kapıya ulaş]
    D --> E{Yenilmesi gereken kirpi kaldı mı?}
    E -- Evet --> B
    E -- Hayır --> F[Sonraki bölüm]
```

### Temel mekanikler

- **Zıplama ve çift zıplama:** Karakter havadayken ikinci kez zıplayarak geniş boşlukları ve yüksek platformları aşar.
- **Saldırı:** Karakter öne doğru atılır ve önündeki kısa mesafeye vurur.
- **Kirpiyi ezme:** Kirpinin üstüne düşmek onu yener ve karakteri yukarı sektirir.
- **Tuzaklar:** Diken, çit, çalı, su ve lav karakteri bölümün başına döndürür. Bazı dikenler zemine ya da bloğa girip çıkar, bu yüzden geçiş için doğru an beklenmelidir.
- **Hareketli platformlar:** Yatay veya dikey hareket eder, karakteri üzerinde taşır.

Oyunda can sistemi yoktur. Karakter yenildiğinde bulunduğu bölümün başlangıç noktasına döner.

### Bölümler

| Bölüm | Öne çıkan ögeler |
|---|---|
| 1 | Temel hareketler, ilk hareketli platform, su ve çalı tuzakları |
| 2 | Yükseğe tırmanma, sandık platformlar, zemine girip çıkan ilk dikenler |
| 3 | Kirpiyle karşılaşma, süzülen platformlar, kilitli kapı |
| 4 | Asansör platform, ters yönde çalışan platform çifti, bloktan ve zeminden çıkan dikenler, kirpi |

## Kontroller

| Eylem | Tuş |
|---|---|
| Hareket | <kbd>←</kbd> <kbd>→</kbd> |
| Zıplama | <kbd>Space</kbd> |
| Çift zıplama | Havadayken <kbd>Space</kbd> |
| Saldırı | <kbd>X</kbd> |
| Duraklatma / devam etme | <kbd>Esc</kbd> veya sağ üstteki **II** düğmesi |
| İntroda kareler arası geçiş | <kbd>←</kbd> <kbd>→</kbd> veya ekrandaki oklar |
| İntroyu atlama | <kbd>Esc</kbd> veya **İntroyu Atla** düğmesi |

## Özellikler

- Zorluğu kademeli olarak artan dört bölüm
- Oyuna özel çizilmiş karakter, karo seti ve arayüz ögeleri
- Altı karelik, oyuncunun kendi hızında ilerlettiği intro ve altı karelik outro
- Yatay ve dikey hareketli platformlar, girip çıkan dikenler
- Devriye gezen, uçurum ve duvar kenarında dönen kirpi düşmanı
- Kirpiyi yenmenin iki yolu: vurmak veya üstüne basmak
- Düşman yenilmeden açılmayan bölüm kapıları
- Bölümler arasında elma temalı geçiş videosu
- Elma sayacı, ana menü, stüdyo açılış ekranı ve duraklatma menüsü

## Ekran Görüntüleri

| Bölüm 1 | Bölüm 2 |
|:---:|:---:|
| <img src="ekran_goruntuleri/bolum_1.png" alt="Bölüm 1: başlangıç alanı ve kontrol ipuçları" width="420"> | <img src="ekran_goruntuleri/bolum_2.png" alt="Bölüm 2: sandıklarla yükseğe tırmanma" width="420"> |
| Başlangıç alanı ve kontrol ipuçları | Sandıklarla yükseğe tırmanma |

| Bölüm 3 | Bölüm 4 |
|:---:|:---:|
| <img src="ekran_goruntuleri/bolum_3.png" alt="Bölüm 3: dikenli çukurlar" width="420"> | <img src="ekran_goruntuleri/bolum_4.png" alt="Bölüm 4: hareketli platformlar ve dikenli blok" width="420"> |
| Dikenli çukurlar | Hareketli platformlar ve dikenli blok |

| İntro | Bölüm geçişi |
|:---:|:---:|
| <img src="ekran_goruntuleri/intro.png" alt="İntro: ağaçtan düşen elma" width="420"> | <img src="ekran_goruntuleri/gecis_videosu.png" alt="Bölüm geçiş videosu: yenen elma" width="420"> |
| Hikâyeyi başlatan elma | Bölüm sonunda yenen elma |

## Kurulum ve Çalıştırma

### Oynamak için

Oyunun yayımlanmış sürümüne [itch.io sayfasından](https://muberra-00.itch.io/pomme) ulaşabilirsiniz.

### Projeyi Godot'ta açmak için

1. [Godot 4.7.2](https://godotengine.org/download) sürümünü indirin. .NET sürümüne gerek yoktur.
2. Depoyu bilgisayarınıza alın:

   ```bash
   git clone https://github.com/muberra-00/pomme.git
   ```

   Git kullanmıyorsanız depo sayfasında **Code > Download ZIP** seçeneğini kullanıp dosyayı bir klasöre çıkarın.
3. Godot'u açın, **İçe Aktar (Import)** düğmesine basın ve klasördeki `project.godot` dosyasını seçin.
4. Görsel ve ses dosyalarının ilk içe aktarımının bitmesini bekleyin.

> **Sesler hakkında:** Ses efektlerinin lisansı dosyaların herkese açık paylaşılmasına uygun olmadığı için `coin_pickup.wav`, `enemy_hit_sfx.wav`, `hurt.wav`, `jump.wav` ve `level_complete.wav` bu depoda aynı adlı sessiz dosyalarla değiştirilmiştir. Oyunun sesli sürümü [itch.io sayfasındadır](https://muberra-00.itch.io/pomme).
5. Oyunu başlatmak için sağ üstteki **Çalıştır** düğmesine (<kbd>F5</kbd>, macOS'te <kbd>Cmd</kbd>+<kbd>B</kbd>) basın.

Tek bir bölümü denemek için `Scenes/Levels` içindeki sahneyi açıp **Geçerli Sahneyi Çalıştır** düğmesini kullanabilirsiniz.

## Teknolojiler

| Araç | Kullanım amacı |
|---|---|
| Godot 4.7.2 | Oyun motoru |
| GDScript | Oyun kodları |
| Procreate | Karakter ve karo çizimleri |
| Adobe Premiere Pro | Bölüm geçiş videosu |
| Convertio | Videonun MP4'ten OGV'ye dönüştürülmesi |

### Proje yapısı

```text
├── Assets/              Görseller, yazı tipleri, sesler ve açılış görselleri
├── background/          Orman arka planı
├── Intro/               Stüdyo ekranı, intro ve outro sahneleri ile kareleri
├── Scenes/
│   ├── Levels/          Level_01 – Level_04
│   ├── Managers/        Ses ve sahne geçişi yöneticileri
│   ├── Prefabs/         Oyuncu, kirpi, elma, kapı ve geçiş videosu
│   └── main_menu.tscn   Ana menü
└── Scripts/             Oyun kodları
```

### Başlıca kodlar

| Dosya | Görevi |
|---|---|
| `player.gd` | Hareket, çift zıplama, saldırı, ezme ve yeniden doğma |
| `Enemy.gd` | Kirpinin devriyesi, dönüşleri ve yenilme animasyonu |
| `LevelFinishDoor.gd` | Kapı koşulu, geçiş videosu ve sonraki bölüm |
| `hareket.gd` | Platformların ayarlanabilir mesafe ve süreyle hareketi |
| `diken_hareket.gd` | Diken katmanlarının girip çıkması |
| `pause.gd` | Bölümlerde çalışan duraklatma menüsü |
| `intro.gd`, `outro.gd` | Karelerin gösterimi ve sahne geçişleri |

### Teknik notlar

- Zemin ve tuzaklar ayrı `TileMapLayer` katmanlarındadır. `Traps` grubundaki her nesne karakteri bölümün başına döndürür, böylece yeni tuzaklar oyuncu kodunu değiştirmeden eklenebilir.
- `hareket.gd` ve `diken_hareket.gd` mesafe ile süreyi `@export` değişkenleriyle dışarı açar. Aynı kod farklı platform ve dikenlerde editörden ayarlanarak kullanılır.
- Duraklatma menüsü otomatik yüklenen (Autoload) bir betiktir, her bölüme ayrı ayrı eklenmesi gerekmez.

## Kaynaklar ve Krediler

| Kaynak | Sahibi | Lisans / not |
|---|---|---|
| [2D Platformer – Starter Kit](https://godotengine.org/asset-library/asset/2201) | Games2Play Studios | MIT. Projenin başlangıç noktası; oyuncu kontrolcüsü, skor, kapı ve sahne geçişi temeli bu kitten gelir. |
| Starter kit içindeki özgün karo ve karakter görselleri | [Kenney](https://kenney.nl) | CC0 1.0 |
| Karakter, karo seti, arayüz ve stüdyo amblemi çizimleri | Müberra Çomoğlu | © 2026, tüm hakları saklıdır |
| İntro ve outro görselleri | Müberra Çomoğlu, yapay zekâ aracıyla | Üretken yapay zekâ ile oluşturulmuştur. |
| [Nunito](https://fonts.google.com/specimen/Nunito) yazı tipi | The Nunito Project Authors | SIL Open Font License 1.1 |
| Elma toplama, zıplama, hasar, kirpiye vuruş, bölüm sonu ve geçiş videosu sesleri | [Envato](https://elements.envato.com) | Envato lisansı. Sesler yalnızca bu oyunun parçası olarak kullanılır, ayrıca dağıtılamaz. |

**Yapay zekâ desteği:** Geliştirme sırasında ChatGPT ve Claude'dan yardım alınmıştır. İntro ve outro görselleri üretken yapay zekâ ile oluşturulmuştur. Claude; duraklatma menüsü, intro ve outro, hareketli platform ve diken kodlarının yazımında, hata ayıklamada, bölüm 4 yerleşim planında, intro ve outro karelerinin çözünürlüğünün yükseltilmesinde, oyun başlığı ile açılış ekranının düzenlenmesinde ve bu dosyanın taslağında kullanılmıştır.

Starter kit'in MIT lisans metni depodaki `LICENSE` dosyasında yer alır ve kitten gelen kod için geçerlidir.
