# UI Custom — Dimensi Billing

Folder ini berisi override template Smarty PHPNuxBill. Semua perubahan tampilan berada di `ui/ui_custom/`; template inti `ui/ui/` tidak diubah.

## Struktur Admin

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
│   ├── partials/
│   │   ├── header.tpl
│   │   ├── loader.tpl
│   │   ├── topbar.tpl
│   │   ├── sidebar.tpl
│   │   ├── breadcrumb.tpl
│   │   ├── footer.tpl
│   │   ├── scripts.tpl
│   │   └── footer-end.tpl
│   ├── admin/
│   │   └── login.tpl
│   ├── dashboard.tpl
│   └── header.tpl
├── customer/
│   └── assets/
└── README.md
```

`admin/admin/login.tpl` mengikuti lokasi template login yang dipanggil oleh controller PHPNuxBill. `admin/header.tpl` tetap menjadi override header bawaan untuk halaman admin lain; komponen shell dashboard Dimensi berada di `admin/partials/`.

## Dashboard

Hanya ada satu template dashboard, yaitu `admin/dashboard.tpl`. Controller mengirim kedua mode dashboard ke template ini:
- Mode `dynamic` menampilkan kartu statistik, monitoring sistem, dan dashboard cards.
- Mode widget menampilkan widget PHPNuxBill beserta pengaturan posisi dan refresh.

Kedua mode mempertahankan proses backend dan data yang disiapkan oleh `system/controllers/dashboard.php`.

## Aturan aset

- Aset khusus Admin wajib berada di `admin/assets/`.
- Aset Customer nantinya wajib berada di `customer/assets/`; jangan mencampur CSS, JavaScript, gambar, atau font antar area.
- Jangan menambahkan aset baru ke folder global `ui_custom/assets/` atau `ui_custom/styles/`.
- Jangan mengubah template maupun aset asli di `ui/ui/`.

## Sumber desain

Arah visual Admin mengacu pada https://github.com/dimensidatamedia/dimensi-template/tree/main/adminpanel. Aset desain yang digunakan disimpan lokal di `admin/assets/`.
