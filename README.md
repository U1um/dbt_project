# 🚕 NY Taxi ELT Project: dbt & DuckDB

Proyek ini merupakan implementasi alur **ELT (Extract, Load, Transform)** menggunakan data perjalanan taksi New York (NY Taxi). Fokus utama proyek ini adalah mentransformasi data mentah menjadi *Star Schema* yang siap dianalisis menggunakan **dbt Core** dan **DuckDB**.

## 🏗️ Arsitektur Proyek
1. **Extract & Load**: Menggunakan Python untuk mengambil data dari REST API NY Taxi dan memuatnya ke dalam database lokal DuckDB.
2. **Transform**: Menggunakan dbt (data build tool) untuk membersihkan, menggabungkan, dan memodelkan data di dalam DuckDB.

---

## 🛠️ Persiapan Lingkungan (Setup)

Pastikan Anda telah menginstal Python, lalu jalankan perintah berikut untuk menyiapkan dbt:

1. **Instal dbt Core & dbt-duckdb adapter:**
   ```bash
   pip install dbt-core dbt-duckdb
   ```
2. **Verifikasi Instalasi:**
   ```bash
   dbt --version
   ```
3. **Konfigurasi Profile:** Pastikan file `profiles.yml` Anda sudah mengarah ke file `.duckdb` hasil ingest Python.

---

## 📊 Pemodelan Data (Models)

Transformasi dalam dbt dibagi menjadi tiga lapisan utama:

### 1. Staging (`models/staging/`)
Fokus pada *source alignment* dan *cleaning* ringan (casting tipe data & renaming).
- `stg_yellow_taxi`: Membersihkan data mentah taksi kuning.
- `stg_green_taxi`: Membersihkan data mentah taksi hijau.

### 2. Intermediate (`models/intermediate/`)
Proses transformasi bisnis yang lebih kompleks.
- `int_tripdata_unioned`: Penggabungan (*union*) data taksi kuning dan hijau.
- `int_tripdata_cleaned`: Pembuatan `trip_id` unik, pembersihan data, dan filter periode waktu (hanya data tahun **2019-2020**).

### 3. Marts (`models/marts/`)
Menggunakan **Kimball Modeling (Star Schema)** untuk kebutuhan reporting.
- **Dimensions**: `dim_vendor`, `dim_payment`, `dim_location`.
- **Facts**: `fact_tripdata`.
- **Analytics/Report Tables**: 
  - `mart_monthly_zone_revenue`: Analisis pendapatan bulanan per zona.
  - `mart_payment_behavior`: Tren metode pembayaran penumpang.
  - `mart_vendor_hourly_eficiency`: Efisiensi operasional vendor berdasarkan jam.

---

## 💡 Fitur dbt yang Dieksplorasi
- **dbt-utils**: Menggunakan fungsi `dbt_utils.generate_surrogate_key` untuk membuat `trip_id` yang unik dan konsisten pada lapisan intermediate.
- **dbt Seeds**: Digunakan untuk memuat data referensi statis dari file CSV (seperti pemetaan nama lokasi dan tipe pembayaran).
- **Macros**: Implementasi macro pada `dim_vendor` untuk efisiensi kode dan skalabilitas jika terjadi penambahan data vendor di masa depan.
- **Data Quality (Tests)**: Menjamin integritas data dengan pengujian `unique` dan `not_null` pada kolom-kolom kunci.

---

## 🚀 Cara Menjalankan

1. **Load Seed Data:**
   ```bash
   dbt seed
   ```
2. **Jalankan Transformasi:**
   ```bash
   dbt build
   ```
   *(Perintah ini akan menjalankan `run` sekaligus `test` secara berurutan).*

3. **Generate Dokumentasi:**
   ```bash
   dbt docs generate
   dbt docs serve
   ```


### Resources:
- Learn more about dbt [in the docs](https://docs.getdbt.com/docs/introduction)
- Check out [Discourse](https://discourse.getdbt.com/) for commonly asked questions and answers
- Join the [chat](https://community.getdbt.com/) on Slack for live discussions and support
- Find [dbt events](https://events.getdbt.com) near you
- Check out [the blog](https://blog.getdbt.com/) for the latest news on dbt's development and best practices
