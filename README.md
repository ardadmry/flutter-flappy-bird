# Flutter Flappy Bird Oyunu

*Flutter* ve *Flame* oyun motoru kullanılarak geliştirilmiş, özel görseller, ses efektleri ve piksel yazı tipi içeren detaylı bir Flappy Bird oyun projesidir.

## Ekran Görüntüleri

<table>
  <thead>
    <tr>
      <th align="center">Ana Menü</th>
      <th align="center" colspan="3">Oynanış</th>
      <th align="center">Oyun Sonu / Skor</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center"><img src="screenshots/menu.png" alt="Ana Menü" width="160"></td>
      <td align="center"><img src="screenshots/gameplay1.png" alt="Oynanış 1" width="170"></td>
      <td align="center"><img src="screenshots/gameplay2.png" alt="Oynanış 2" width="165"></td>
      <td align="center"><img src="screenshots/gameplay3.png" alt="Oynanış 3" width="175"></td>
      <td align="center"><img src="screenshots/gameover.png" alt="Oyun Sonu" width="160"></td>
    </tr>
  </tbody>
</table>

## Özellikler

- **Flame Oyun Döngüsü ve Fizik:** Akıcı kuş hareketi, zıplama/yerçekimi mekaniği ve engel/çarpışma kontrolleri
- **Ses Efektleri:** `flame_audio` ile oyun içi ses efektleri ve ses yönetimi
- **Özel Görseller ve Tema:** Farklı kuş ve buton görselleri (`assets/images/birds/`, `assets/images/buttons/`) ile `Game` (`pixel.otf`) yazı tipi desteği
- **Skor ve Tekrar Oynama:** Anlık skor takibi, oyun sonu ekranı ve yeniden başlatma akışı

## Kullanılan Teknolojiler ve Paketler

- **Flutter** & **Dart** (SDK `^3.11.1`)
- **flame** (`^1.37.0`) — 2D oyun motoru
- **flame_audio** (`^2.12.1`) — Ses efektleri ve ses oynatma
- **cupertino_icons** (`^1.0.8`) — İkon desteği

## Kurulum ve Çalıştırma

Projeyi yerel ortamınızda çalıştırmak için aşağıdaki adımları izleyebilirsiniz:

```bash
# Depoyu klonlayın
git clone https://github.com/ardadmry/flutter-flappy-bird.git

# Proje dizinine gidin
cd flutter-flappy-bird

# Gerekli paketleri yükleyin
flutter pub get

# Uygulamayı başlatın
flutter run
```


> **Not:** Proje eğitim amaçlı geliştirildiği için kaynak kodlarda ve `pubspec.yaml` dosyasında paket adı `okul_odev` olarak tanımlanmıştır.
