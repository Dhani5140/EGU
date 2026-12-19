# Arsip: MR, PR, RFQ & Vendor Selection

Modul custom Material Request (MR), Purchase Request (PR), RFQ, dan Vendor Selection (Vensel)
**sudah tidak dipakai di EGU** dan dikeluarkan dari build extension.

File-file di folder ini adalah source aslinya (struktur foldernya sama seperti semula).
Ekstensinya diganti jadi `.al.txt`, karena compiler AL tetap meng-compile file `.al` di subfolder mana pun dalam project.

## Isi arsip
- Codeunit: Material Req. Function/Approval, PR Material Function/Approval, RFQ Function/Approval, MII Workflow (approval workflow MR/PR/RFQ)
- Page: semua page MR, PR, RFQ, Vensel, dan Show Document (MR/PR/RFQ/Vensel)
- Report & layout: Material Request, PR Material Printout, RFQ Printout, Vendor Evaluation

## Yang tetap ada di project
- **Semua table MR/PR/RFQ/Vensel** (Material Req. Header/Line, PR Material Header/Line, RFQ Header/Line/Line Details/Vendor List, RFQ_Vendor_, VendorselHead, Vensel Header, Employee_Req, Request Dept) beserta enum-nya.
  Isinya hanya struktur data (semua trigger/procedure dibuang) dan ditandai `ObsoleteState = Pending` (tag 1.0.0.60).
  Alasannya: extension internal klien **EGUSB Export API** punya query ke table-table ini, dan data lama tetap aman tanpa Force Sync.
  Versi lengkap table (dengan logic) ada di git history sebelum commit ini.
- Table **MR Usage Category**: masih dipakai Mapping COA Expense, Item Journal, dan Invt. Document
- Enum **PR Type** dan **PR Asset Line Type**: masih dipakai field di Purchase/Purch. Rcpt./Purch. Inv. Line
- Field MR/PR/RFQ di table extension (Purchase Line, Item Ledger Entry, Purch. Inv. Line, dan lainnya), supaya data histori tetap aman. Trigger yang memanggil objek modul sudah di-comment.

## Kalau mau dinyalakan lagi
1. Pindahkan file kembali ke lokasi semula dan hapus akhiran `.txt`.
2. Uncomment bagian yang diberi tanda di Sub.Codeunit, table extension (Invt. Document Line, Item Journal Line, Purchase Line), page extension Purch. Order dan No. Series, MII Setup page, lalu kembalikan entri di permission set.
