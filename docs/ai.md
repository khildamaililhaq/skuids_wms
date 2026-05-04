# AI Documentation - SKU WMS

Dokumen ini menjelaskan arsitektur layanan (service layer) yang mengikuti prinsip SOLID, pola `dry-initializer`, dan pola `Result` untuk konsistensi eksekusi.

## Ringkasan Arsitektur

- Model ActiveRecord tetap fokus pada validasi dan relasi.
- Efek samping bisnis (stock movement, transaksi keuangan) dipindahkan ke service object.
- Callback model masih digunakan, tetapi hanya sebagai pemicu untuk service.
- Semua service memakai pola `ApplicationService` dan mengembalikan `Result`.

## Struktur Layanan

Semua service berada di `app/services` dan di-organisasi per domain.

- `ApplicationService` - base class dengan `dry-initializer` dan metode `.call`.
- `Result` - objek hasil eksekusi (`success?`, `failure?`, `value`, `error`).

### Katalog Service

| Service | Tanggung Jawab | Input | Output |
| --- | --- | --- | --- |
| `Invoices::CreateIncomeTransaction` | Membuat transaksi pemasukan saat invoice dibayar | `invoice` | `Result` |
| `PurchaseOrders::ProcessCompletion` | Membuat stock IN dan transaksi expense saat PO selesai | `purchase_order` | `Result` |
| `ProjectExecutions::DeductStock` | Membuat stock OUT saat eksekusi proyek berjalan | `project_execution` | `Result` |
| `Inventory::RecalculateStock` | Hitung ulang stok material | `material` | `Result` (value: stok baru) |

## Pola Result

`Result` digunakan agar setiap service mengembalikan hasil yang konsisten.

- `Result.success(value)` untuk sukses
- `Result.failure(error)` untuk gagal

## Contoh Penggunaan

### Memproses PO selesai

```ruby
result = PurchaseOrders::ProcessCompletion.call(purchase_order: @purchase_order)

if result.failure?
  Rails.logger.error("Gagal memproses PO: #{result.error}")
end
```

### Recalculate stok

```ruby
result = Inventory::RecalculateStock.call(material: material)

if result.success?
  puts "Stok terbaru: #{result.value}"
end
```

## Panduan Menambah Service Baru

1. Buat service baru di domain yang sesuai, misalnya `app/services/invoices/...`.
2. Gunakan `ApplicationService` dan deklarasi dependency dengan `option`.
3. Kembalikan `Result.success` atau `Result.failure`.
4. Hindari akses langsung ke `params` di service. Terima input eksplisit.
5. Jangan letakkan logika bisnis baru di callback model.

## Konvensi Penamaan

- Nama kelas menggunakan domain: `Domain::ActionName`.
- Nama file sesuai snake_case: `domain/action_name.rb`.
- Input service menggunakan `option :entity` dari `dry-initializer`.

## Catatan Pemeliharaan

- Callback model tetap minimal dan hanya memanggil service.
- Jika service digunakan di controller, lakukan pengecekan `result.failure?` dan tampilkan pesan yang sesuai.
- Semua teks yang user-facing harus dalam Bahasa Indonesia.
