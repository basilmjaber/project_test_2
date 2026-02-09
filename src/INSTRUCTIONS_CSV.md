# 📋 دليل رفع بيانات CSV - نظام إدارة المعدات

## 🚀 الخطوات السريعة

### 1️⃣ تسجيل الدخول كـ Admin
```
Username: admin
Password: admin123
```

### 2️⃣ رفع ملف CSV
1. بعد تسجيل الدخول، انتقل لأسفل الصفحة
2. اضغط على زر **"Afficher le chargeur CSV"**
3. اختر ملف CSV الخاص بك (5073 صف)
4. انتظر حتى اكتمال الرفع

### 3️⃣ اختبار البحث
- سجل دخول كـ User:
  ```
  Username: user
  Password: user123
  ```
- ابحث عن رقم تسلسلي من البيانات

---

## 📝 تنسيق ملف CSV المطلوب

### الأعمدة (بالترتيب):
```
Nom, Modèle, Date de livraison, Date d'expiration de la garantie, Client, Region, Ville, Libelle Agence, Cycle Maintenance, Date de réforme, Date de début de garantie, Statut, Durée de garantie
```

### مثال على صف البيانات:
```csv
Nom,Modèle,Date de livraison,Date d'expiration de la garantie,Client,Region,Ville,Libelle Agence,Cycle Maintenance,Date de réforme,Date de début de garantie,Statut,Durée de garantie
SN12345,HITACHI 110,01/01/2023,01/01/2025,Credit Agricole,Casablanca,Casablanca,HAY HASSANI,6 mois,01/01/2030,01/01/2023,En garantie,24 mois
```

---

## 🎯 البيانات المعروضة للمستخدم

عند البحث، يظهر للمستخدم:

| العمود | المصدر من CSV | مثال |
|--------|---------------|-------|
| **Machine** | `Modèle` | HITACHI 110 |
| **Client** | `Client` | Credit Agricole |
| **Agence** | `Libelle Agence` | HAY HASSANI |
| **Status** | `Statut` | ✅ Garantie / ✅ Maintenance / ❌ Hors contrat |

---

## 🔍 كيف يعمل Status؟

النظام يتعرف تلقائياً على الحالة من عمود `Statut`:

- إذا كان النص يحتوي على **"garantie"** أو **"warranty"** → ✅ **Garantie** (أخضر)
- إذا كان النص يحتوي على **"maintenance"** → ✅ **Maintenance** (أخضر)
- إذا كان النص يحتوي على **"hors"** أو **"contrat"** → ❌ **Hors contrat** (أحمر)
- إذا لم يُعثر على الرقم التسلسلي → ❌ **Référence non trouvée** (وردي)

---

## ⚙️ API Endpoints (للمطورين)

### رفع CSV
```bash
POST /make-server-c3210e8f/equipment/upload-csv
Body: { "data": [...] }
```

### البحث
```bash
GET /make-server-c3210e8f/equipment/search?q=SN12345
```

### عرض جميع البيانات (أول 100)
```bash
GET /make-server-c3210e8f/equipment/all
```

### حذف جميع البيانات
```bash
DELETE /make-server-c3210e8f/equipment/all
```

---

## 📌 ملاحظات مهمة

1. ✅ النظام يدعم **5073 صف** بدون مشاكل
2. ✅ البحث يعمل بـ **exact match** أولاً ثم **partial match**
3. ✅ CSV parser يتعامل مع **الفواصل داخل النصوص** (quotes)
4. ✅ البيانات تُخزن في **Supabase KV Store** (لا حاجة لإنشاء جداول)
5. ⚠️ رفع ملف CSV جديد سيضيف البيانات (لا يحذف القديمة) - استخدم DELETE endpoint إذا أردت إعادة التعيين

---

## 🛠️ استكشاف الأخطاء

### لم يظهر أي نتائج؟
- تأكد من رفع CSV بنجاح (يجب أن ترى رسالة "✅ X équipements importés avec succès!")
- تحقق من أن الرقم التسلسلي موجود في عمود `Nom`

### خطأ أثناء الرفع؟
- تأكد من أن CSV يحتوي على جميع الأعمدة الـ 13
- تأكد من أن الترويسة (header) مكتوبة بشكل صحيح

### Status لا يظهر بشكل صحيح؟
- تأكد من أن عمود `Statut` يحتوي على الكلمات المفتاحية: "garantie", "maintenance", "hors", "contrat"

---

## 👨‍💻 تم التطوير بواسطة
نظام Technicfile - إدارة المعدات
