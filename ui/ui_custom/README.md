# UI Custom — Dimensi Billing

Folder ini berisi override template Smarty PHPNuxBill. File di sini terpisah dari template inti `ui/ui/`, sehingga penyesuaian tampilan tidak mengubah core.

## Struktur

```text
ui_custom/
├── admin/
│   ├── assets/
│   │   ├── css/
│   │   ├── js/
│   │   ├── images/
│   │   ├── fonts/
│   │   ├── webfonts/
│   │   └── svg/
│   ├── admin/
│   │   └── login.tpl
│   ├── dimensi/
│   │   └── komponen layout admin
│   ├── dashboard.tpl
│   ├── dashboard-new.tpl
│   └── header.tpl
└── customer/
    └── assets/
```

## Aturan aset

- Semua aset khusus Admin wajib berada di `admin/assets/`.
- CSS Admin berada di `admin/assets/css/`; JavaScript di `admin/assets/js/`; gambar di `admin/assets/images/`; font di `admin/assets/fonts/` atau `admin/assets/webfonts/`.
- Aset Customer nantinya hanya berada di `customer/assets/`. CSS, JavaScript, gambar, dan font Customer tidak dicampur dengan aset Admin.
- Jangan menambahkan aset baru ke folder `ui_custom/assets/` atau `ui_custom/styles/`.
- Jangan mengubah template maupun aset asli di `ui/ui/`.

## Integrasi PHPNuxBill

Route, autentikasi, CSRF, CAPTCHA, session, controller, data billing, dan logika widget tetap menggunakan backend PHPNuxBill. Perubahan tampilan dilakukan melalui template override di folder ini.

## Sumber desain

Arah visual Admin mengacu pada https://github.com/dimensidatamedia/dimensi-template/tree/main/adminpanel. Aset yang diperlukan disimpan lokal di `admin/assets/`; halaman tidak perlu mengambil aset desain dari GitHub saat dijalankan.
