# UI Custom — Dimensi Billing

Folder ini adalah override template Smarty PHPNuxBill. Template di sini memiliki prioritas di atas template bawaan `ui/ui/`, sehingga perubahan tetap terpisah dari core dan lebih aman saat pembaruan.

## Status implementasi

- `admin/dashboard.tpl`: dashboard admin dengan lapisan visual Dimensi Admin.
- Data widget, pengaturan posisi dashboard, route, autentikasi, dan controller tetap memakai PHPNuxBill.
- Template bawaan tidak dihapus atau diubah.

## Menambahkan halaman

Salin template bawaan dari `ui/ui/` ke path relatif yang sama di folder ini, kemudian modifikasi salinannya. Contoh: `ui/ui/admin/customers/list.tpl` menjadi `ui/ui_custom/admin/customers/list.tpl`.

Jangan menyalin controller atau mengubah proses billing hanya untuk mengganti tampilan.

## Sumber desain

Arah visual mengacu pada template adminpanel di https://github.com/dimensidatamedia/dimensi-template/tree/main/adminpanel. Integrasi dilakukan bertahap; aset yang lisensinya belum diverifikasi tidak disalin.
