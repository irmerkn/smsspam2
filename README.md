
# SMS Spam Engelleme (Flutter, Android)
Bu paket **lib/** kaynak kodlarını ve **pubspec.yaml** dosyasını içerir. Platform scaffold dosyalarını oluşturmak için önce aşağıdaki komutu çalıştırın (boş bir klasörde ya da bu klasörde):

```bash
flutter create .
```

Ardından bağımlılıkları yükleyin:
```bash
flutter pub get
```

## Android izinleri
`android/app/src/main/AndroidManifest.xml` içine şu izinleri ekleyin (flutter create sonrası dosya oluşur):

```xml
<uses-permission android:name="android.permission.RECEIVE_SMS" />
<uses-permission android:name="android.permission.READ_SMS" />
<uses-permission android:name="android.permission.RECEIVE_BOOT_COMPLETED" />
```

## Hive adapter
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## Çalıştırma
Gerçek Android cihaz bağlayın ve:
```bash
flutter run
```
**Not:** iOS'ta SMS içeriğine erişim sınırlandırıldığı için bu uygulama Android odaklıdır.
