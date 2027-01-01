# UI Custom — Dimensi Billing

Folder ini adalah override template Smarty PHPNuxBill. Template di sini memiliki prioritas di atas template bawaan `ui/ui/`, sehingga perubahan tetap terpisah dari core dan lebih aman saat pembaruan.

## Status implementasi

- `admin/header.tpl`: mempertahankan header, pencarian, menu, hak akses, dan navigasi asli PHPNuxBill; menambahkan gaya Dimensi Admin pada topbar dan sidebar.
- `admin/dashboard.tpl`: dashboard admin dengan lapisan visual Dimensi Admin.
- Semua route, data widget, pengaturan posisi dashboard, autentikasi, controller, dan logika billing tetap milik PHPNuxBill.
- Header bawaan dimuat eksplisit melalui resource Smarty `default:`; template bawaan tidak dihapus atau diubah.
- Tidak ada aset template pihak ketiga yang disalin pada tahap ini.

## Menambahkan halaman

Salin template bawaan dari `ui/ui/` ke path relatif yang sama di folder ini, kemudian modifikasi salinannya. Contoh: `ui/ui/admin/customers/list.tpl` menjadi `ui/ui_custom/admin/customers/list.tpl`.

Jangan menyalin controller atau mengubah proses billing hanya untuk mengganti tampilan.

## Sumber desain

Arah visual mengacu pada template adminpanel di https://github.com/dimensidatamedia/dimensi-template/tree/main/adminpanel. Implementasi dilakukan bertahap dengan menjaga navigasi dan fitur PHPNuxBill tetap berfungsi. Periksa lisensi aset sebelum menyalin file dari template sumber.
