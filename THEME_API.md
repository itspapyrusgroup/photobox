# Theme API untuk Flutter

Panduan ini menjelaskan cara aplikasi Photobox mengambil tema beranda aktif dari BFF dan menerapkannya di Flutter.

## Konfigurasi koneksi

Isi konfigurasi lingkungan aplikasi melalui halaman konfigurasi:

- `bff_api_url`: URL dasar BFF, misalnya `https://api.papyrusphotobox.com`.
- `bff_api_key`: API key BFF.

Jangan menambahkan path endpoint tema pada `bff_api_url`; aplikasi menambahkan path request sendiri. Request mengirim API key pada header `X-API-Key`.

## Mengambil tema aktif

```http
GET {bff_api_url}/configuration/theme/active?branch_id={branch_id}
X-API-Key: {bff_api_key}
Accept: application/json
```

Contoh:

```http
GET https://api.papyrusphotobox.com/configuration/theme/active?branch_id=1
X-API-Key: YOUR_API_KEY
Accept: application/json
```

Branch tanpa tema khusus akan memakai tema aktif default branch `0`. Respons memuat `activeTheme`, yaitu ID tema yang aktif, bersama seluruh konfigurasi tampilannya.

## Contoh respons

```json
{
  "branchId": 1,
  "activeBranchId": 0,
  "configBranchId": 0,
  "activeTheme": "papyrus-blue",
  "colors": {
    "background": "#FCE5E1",
    "backgroundGradientColor": "#DCEBF4",
    "backgroundGradientRange": 0.65,
    "headlineSelfie": "#F48395",
    "headlineEdit": "#BA94DD",
    "headlinePublish": "#46A0DF",
    "button": "#F48395",
    "buttonText": "#FFFFFF",
    "primary": "#46A0DF",
    "surface": "#F5F7FA",
    "text": "#252525",
    "logo": "/theme-assets/papyrus_logo_wide.png"
  },
  "images": [
    {
      "url": "/document?objectPath=static%2Ffiles%2Ftheme-logos%2Fabc123-logo.png",
      "x": 0.5,
      "y": 0.2,
      "width": 0.1,
      "height": 0.175,
      "scale": 0.25,
      "rotation": 0,
      "zIndex": 1
    }
  ]
}
```

### Field yang digunakan Flutter

| Field | Penggunaan |
| --- | --- |
| `activeTheme` | ID tema yang sedang aktif. |
| `colors.primary` | Warna utama aplikasi dan `ColorScheme.primary`. |
| `colors.surface` | Warna surface aplikasi. |
| `colors.text` | Warna teks umum. |
| `colors.background` | Warna awal gradient beranda. |
| `colors.backgroundGradientColor` | Warna tujuan gradient. Tema baru memakai default `#DCEBF4`; tema lama tanpa field ini mempertahankan warna latarnya. |
| `colors.backgroundGradientRange` | Titik akhir transisi gradient dari `0.01` sampai `1`; default `0.65`. |
| `colors.headlineSelfie`, `headlineEdit`, `headlinePublish` | Warna tiap bagian headline. |
| `colors.button`, `colors.buttonText` | Warna tombol dan teks tombol beranda. |
| `colors.logo` | URL/path logo. Jika kosong atau gagal dimuat, aplikasi memakai logo lokal. |
| `images[]` | Daftar gambar dekorasi default. Halaman tanpa override gambar sendiri akan menggunakannya. Posisi `x` dan `y` ternormalisasi dari `0` sampai `1`; `width` dan `height` juga fraksi ukuran layar. `rotation` dalam derajat dan `zIndex` mengatur urutan lapisan. |

### Konfigurasi warna dan gambar per halaman

Warna dasar dan daftar gambar awal tetap berada di `colors` dan `images`. Override per halaman disimpan di `colors.pages` dengan nama `home`, `scan`, `greeting`, atau `capture`. Setiap halaman dapat mengatur warna `background`, `backgroundGradientColor`, `backgroundGradientRange`, `headlineSelfie`, `headlineEdit`, `headlinePublish`, `button`, `buttonText`, `primary`, `surface`, dan `text`, serta daftar gambar `images`, secara terpisah. Field warna yang tidak diisi mewarisi nilai warna dasar. Jika `images` tidak diisi, halaman mewarisi `images[]` lama; array kosong berarti tidak menampilkan gambar dekorasi pada halaman tersebut.

```json
{
  "colors": {
    "background": "#FCE5E1",
    "button": "#F48395",
    "pages": {
      "scan": {
        "background": "#E8F2FA",
        "button": "#46A0DF",
        "images": [
          { "url": "/theme-assets/scan-decor.png", "x": 0.15, "y": 0.2, "width": 0.1, "height": 0.15, "scale": 0.25, "rotation": 0, "zIndex": 1 }
        ]
      },
      "greeting": { "headlineSelfie": "#BA94DD", "images": [] },
      "capture": { "button": "#252525", "buttonText": "#FFFFFF" }
    }
  }
}
```

Halaman Flutter menggunakan override `scan` untuk pemindaian QR, `greeting` untuk sapaan, dan `capture` untuk pengambilan foto. Override gambar di halaman yang belum memiliki daftar sendiri mewarisi `images[]` tingkat atas. Logo masih dibagi oleh semua halaman.

Warna dikirim sebagai `#RRGGBB`; aplikasi menambahkan alpha penuh saat membuat `Color`. `backgroundGradientRange` adalah angka fraksi, bukan persen: `0.65` berarti gradient mencapai warna tujuan pada 65% arah gradient.

## Contoh pemanggilan Dart

Aplikasi sudah menyediakan `requiredHttpHeadersProvider`, yang menambahkan header API key dan referer perangkat. Contoh request yang setara:

```dart
final response = await http.get(
  Uri.parse('$bffApiUrl/configuration/theme/active?branch_id=$branchId'),
  headers: {
    'X-API-Key': bffApiKey,
    'Accept': 'application/json',
  },
);

if (response.statusCode != 200) {
  throw Exception(
    'Gagal mengambil tema: HTTP ${response.statusCode}: ${response.body}',
  );
}

final data = jsonDecode(response.body) as Map<String, dynamic>;
final activeTheme = data['activeTheme'] as String?;
final colors = Map<String, dynamic>.from(data['colors'] as Map? ?? {});
final images = List<Map<String, dynamic>>.from(data['images'] as List? ?? []);
```

Di proyek ini, request, parsing warna/aset, fallback, dan refresh berkala ditangani oleh `homeThemeProvider` di `lib/features/customer_home/model/home_theme.dart`. Tema kemudian digunakan oleh `App`, `CustomerHomePage`, dan widget `Content`/`Headline`.

## Path gambar

- Path seperti `/theme-assets/papyrus_logo_wide.png` dibaca dari host BFF yang sama.
- Path `/document?objectPath=...` dibaca melalui endpoint dokumen BFF. API key juga dikirim sebagai header gambar.
- Jika API mengembalikan `/static/files/...`, aplikasi mengubahnya menjadi request `/document?objectPath=static/files/...`.

Pastikan URL gambar dapat diakses dari perangkat booth dan endpoint dokumen mengizinkan API key yang digunakan aplikasi.

## Jika tema tidak berubah

1. Pastikan `bff_api_url` mengarah ke BFF dan `bff_api_key` valid.
2. Periksa request `GET /configuration/theme/active?branch_id=...` dan body responsnya.
3. Pastikan `branchId` aplikasi sesuai dengan branch yang tema aktifnya diatur.
4. Periksa log debug `[home-theme]`. Respons non-2xx dicatat beserta URL, status, dan body; aplikasi mempertahankan tema terakhir yang berhasil dimuat atau memakai default.
5. Untuk `404 Page Not Found`, pastikan deployment BFF memiliki route `/configuration/theme/active`. BFF pada proyek backend juga menyediakan alias `/api/configuration/theme/active`.
6. Untuk logo/gambar yang gagal, periksa URL `colors.logo` atau `images[].url` dan akses endpoint gambar dari perangkat.
