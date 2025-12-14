# Amazon Satış Verisi – SQL Raporlama Projesi

## 1. Proje Amacı
Bu proje, Amazon benzeri bir e-ticaret platformuna ait satış verileri kullanılarak  
**satış performansı**, **müşteri davranışları** ve **ürün/kategori katkılarının**  
SQL Server (SSMS) üzerinde analiz edilmesini amaçlamaktadır.

Proje, iş odaklı raporlama yaklaşımıyla:
- Aylık ve yıllık satış trendlerini,
- Müşteri tekrar satın alma davranışlarını,
- Kategori bazlı satış katkılarını

karar destek amaçlı raporlar halinde sunar.

---

## 2. Kullanılan Dataset
- **Kaynak:** Kaggle – Amazon Sales Dataset  
- **Link:** https://www.kaggle.com/datasets/rohiteng/amazon-sales-dataset  
- **Veri Tipi:** Transaction-level (satır bazlı satış verisi)

### Dataset Kolonları
- OrderID  
- OrderDate  
- CustomerID  
- CustomerName  
- ProductID  
- ProductName  
- Category  
- Brand  
- Quantity  
- UnitPrice  
- Discount  
- Tax  
- ShippingCost  
- TotalAmount  
- PaymentMethod  
- OrderStatus  
- City  
- State  
- Country  
- SellerID  

---

## 3. İş Senaryosu
Bir e-ticaret şirketinin yöneticileri:
- Satış performansını aylık ve yıllık bazda izlemek,
- Müşteri sadakatini (repeat rate) ölçmek,
- Hangi kategori ve ürünlerin ciroya daha fazla katkı sağladığını görmek

istemektedir.

Bu proje, söz konusu iş ihtiyaçlarını karşılayacak SQL raporlarını üretir.

---

## 4. Kullanılan Teknolojiler
- **Veritabanı:** Microsoft SQL Server  
- **IDE:** SQL Server Management Studio (SSMS)  
- **Dil:** T-SQL  
- **Versiyonlama:** Git / GitHub  

---

## 5. Veri Modeli
Proje başlangıç aşamasında **tek tablo (denormalized)** yapı kullanır.

- Grain: **OrderID – Product level**
- Analizler yalnızca **Completed** siparişler üzerinden yapılır.
- `TotalAmount` alanı net satış tutarı olarak kabul edilmiştir.

---

## 6. KPI ve Metrik Tanımları

| KPI | Açıklama |
|---|---|
| Total Revenue | Toplam net satış tutarı |
| Total Orders | Toplam sipariş sayısı |
| Total Quantity | Satılan toplam ürün adedi |
| Active Customers | En az 1 sipariş veren müşteri |
| Average Order Value | Sipariş başına ortalama ciro |
| Repeat Customer Rate | Tekrar satın alan müşteri oranı |

---

## 7. Raporlar

### 7.1 Aylık Satış Performansı
- Aylık ciro
- Sipariş sayısı
- Aktif müşteri sayısı
- Ortalama sipariş tutarı

### 7.2 Yıllık Satış ve YoY Büyüme
- Yıllık toplam ciro
- Bir önceki yıla göre büyüme (YoY)

### 7.3 Müşteri Davranışı Analizi
- Toplam müşteri sayısı
- Tekrar satın alan müşteri sayısı
- Repeat customer rate

### 7.4 Kategori Bazlı Satış Performansı
- Kategori bazlı ciro
- Satış adedi
- Sipariş katkısı

---

## 8. Proje Dizin Yapısı

```text
amazon-sql-reporting/
│
├── schema/
│   └── create_amazon_sales_table.sql
│
├── reports/
│   ├── monthly_sales_report.sql
│   ├── yearly_yoy_report.sql
│   ├── customer_behavior_report.sql
│   └── category_performance_report.sql
│
└── README.md

