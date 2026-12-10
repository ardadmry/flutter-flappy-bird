# Flutter Flappy Bird Oyunu

*Flutter* ve *Flame* oyun motoru kullanılarak geliştirilmiş, özel görseller, ses efektleri ve piksel yazı tipi içeren detaylı bir Flappy Bird oyun projesidir.

## Ekran Görüntüleri

| Ana Menü | Oynanış | Oyun Sonu / Skor |
| :---: | :---: | :---: |
| ![Ana Menü](screenshots/menu.png) | ![Oynanış](screenshots/gameplay1.png) ![Oynanış](screenshots/gameplay2.png)  ![Oynanış](screenshots/gameplay3.png)| ![Oyun Sonu](screenshots/gameover.png) |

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

*Not*: Proje paket adı kodlarda *okul_odev* olarak geçmektedir.