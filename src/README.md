# 🔧 Technicfile - نظام إدارة المعدات

نظام متكامل لإدارة المعدات مع QR Codes ومصادقة قائمة على الأدوار.

![Technicfile System](https://img.shields.io/badge/Status-Production%20Ready-brightgreen)
![Version](https://img.shields.io/badge/Version-1.0.0-blue)
![License](https://img.shields.io/badge/License-Private-red)

---

## ✨ المميزات

### 👤 للمستخدمين:
- 🔍 **البحث السريع** عن المعدات بالرقم التسلسلي
- 📱 **QR Code Scanner** على الموبايل
- 📊 **عرض معلومات المعدات** (Machine, Client, Agence, Status)
- 🎨 **تسميات ملونة** للحالة (Garantie/Maintenance/Hors contrat)

### 👨‍💼 للمسؤولين:
- 📤 **رفع ملفات CSV** مع استيراد آلي
- 🔲 **توليد QR Codes** لجميع المعدات
- 📥 **تحميل PDF** يحتوي على جميع QR codes
- 🔍 **بحث متقدم** في مولد QR
- 🖨️ **طباعة QR فردي** لمعدة محددة

---

## 🏗️ البنية التقنية

### Frontend:
- ⚛️ **React 18** + **TypeScript**
- ⚡ **Vite** - Build tool سريع
- 🎨 **Tailwind CSS v4** - Styling حديث
- 📱 **Responsive Design** - يعمل على جميع الأجهزة

### Backend:
- 🔥 **Supabase** - Database & Edge Functions
- 🚀 **Hono** - Web framework سريع
- 💾 **KV Store** - قاعدة بيانات مرنة
- 🔐 **Row Level Security** - أمان مدمج

### Libraries:
- 📊 **html5-qrcode** - QR Scanner
- 🔲 **qrcode.react** - QR Generator
- 📄 **jsPDF** - PDF Generation
- 📦 **Papa Parse** - CSV Parser

---

## 📊 البيانات

- **عدد المعدات:** 3,751
- **التكرارات المتجاهلة:** 1,324
- **الحالات المدعومة:** Garantie, Maintenance, Hors contrat

---

## 🚀 البدء السريع

### المتطلبات:
- Node.js 18+
- npm أو pnpm أو yarn
- حساب Supabase (مجاني)

### التثبيت المحلي:
```bash
# تحميل المشروع
git clone [repository-url]
cd technicfile-system

# تثبيت Dependencies
npm install

# تشغيل Development Server
npm run dev
```

الموقع سيعمل على: `http://localhost:5173`

---

## 🔐 بيانات تسجيل الدخول (Demo)

### مستخدم عادي:
- **Username:** `user`
- **Password:** `user123`

### مسؤول (Admin):
- **Username:** `admin`
- **Password:** `admin123`

> ⚠️ **تحذير:** هذه بيانات وهمية للعرض التوضيحي. في الإنتاج، يجب تغييرها!

---

## 📁 هيكل المشروع

```
technicfile-system/
├── src/
│   ├── components/          # React components
│   │   ├── CSVUploader.tsx  # رفع CSV
│   │   ├── QRGenerator.tsx  # مولد QR
│   │   ├── QRScanner.tsx    # ماسح QR
│   │   └── UserDashboard.tsx
│   ├── utils/               # Utilities
│   │   └── supabase/        # Supabase config
│   ├── styles/              # CSS files
│   └── App.tsx              # Main component
├── supabase/
│   └── functions/
│       └── server/          # Backend API
│           └── index.tsx    # Hono server
├── public/                  # Static assets
└── README.md
```

---

## 🌐 النشر على الإنترنت

### الطريقة الموصى بها - Vercel:

1. **رفع على GitHub:**
   ```bash
   git add .
   git commit -m "Deploy Technicfile System"
   git push
   ```

2. **النشر على Vercel:**
   - اذهب إلى [vercel.com](https://vercel.com)
   - اربط GitHub repository
   - اضغط Deploy
   - ✅ جاهز!

### البدائل:
- **Netlify** - نفس الخطوات تقريباً
- **Cloudflare Pages**
- **AWS Amplify**

📖 **دليل مفصل:** اقرأ `/DEPLOYMENT_GUIDE_AR.md`

📋 **قائمة تحقق:** راجع `/DEPLOYMENT_CHECKLIST.md`

⚡ **بدء سريع:** اتبع `/QUICK_START_AR.md`

---

## 🔧 الأوامر المتاحة

```bash
# Development
npm run dev              # تشغيل dev server

# Production
npm run build            # Build للإنتاج
npm run preview          # معاينة Build

# Linting
npm run lint             # فحص الكود

# Supabase
npx supabase functions deploy  # نشر Backend Functions
```

---

## 📱 المتصفحات المدعومة

- ✅ Chrome/Edge (الموصى به)
- ✅ Firefox
- ✅ Safari
- ✅ Mobile browsers (iOS Safari, Chrome Mobile)

### QR Scanner:
- ✅ يعمل فقط على الموبايل
- ✅ يتطلب HTTPS
- ✅ يحتاج لإذن الكاميرا

---

## 🔒 الأمان

### ما هو آمن:
- ✅ **Public Anon Key** - موجود في Frontend (مصمم ليكون عاماً)
- ✅ **HTTPS** - تلقائي على Vercel/Netlify
- ✅ **Service Role Key** - موجود فقط في Backend

### ما يجب حمايته:
- 🔐 **Service Role Key** - لا تشاركه أبداً
- 🔐 **Database URL** - خاص بـ Backend فقط
- 🔐 **بيانات تسجيل الدخول** - غيّرها في الإنتاج

📖 **المزيد:** راجع `/SECURITY_NOTES_AR.md`

---

## 💰 التكاليف

### مجاني 100%:
- ✅ Vercel Free Tier (100GB/month)
- ✅ Supabase Free Tier (500MB DB)
- ✅ GitHub (unlimited public/private repos)
- ✅ SSL Certificate (تلقائي)

### اختياري:
- 💵 دومين خاص: $10-15/سنة

**إجمالي التكلفة:** **$0** (بدون دومين خاص)

---

## 🔄 التحديثات

### الإصدار 1.0.0 (الحالي):
- ✅ نظام تسجيل الدخول مع أدوار
- ✅ البحث عن المعدات
- ✅ QR Scanner (موبايل)
- ✅ QR Generator + PDF Export
- ✅ CSV Upload مع معالجة التكرارات
- ✅ 3,751 معدة مستوردة

### المخطط مستقبلاً:
- 📊 Dashboard بإحصائيات
- 📝 إدارة المعدات (تعديل/حذف)
- 🔍 Filters متقدمة
- 📤 Export to Excel
- 📱 PWA Support

---

## 📚 التوثيق

### ملفات الدليل:
- 📖 `DEPLOYMENT_GUIDE_AR.md` - دليل النشر الشامل
- ⚡ `QUICK_START_AR.md` - البدء السريع (10 دقائق)
- ✅ `DEPLOYMENT_CHECKLIST.md` - قائمة التحقق
- 🔒 `SECURITY_NOTES_AR.md` - ملاحظات الأمان
- 🔄 `UPDATE_GUIDE_AR.md` - دليل التحديثات
- 📋 `INSTRUCTIONS_CSV.md` - تنسيق CSV

---

## 🆘 المساعدة والدعم

### إذا واجهت مشكلة:

**Build فشل؟**
- تأكد من `package.json` موجود
- تأكد من أن Dependencies مثبتة

**البحث لا يعمل؟**
- افتح Browser Console (F12)
- تأكد من Supabase Functions تعمل

**QR Scanner لا يعمل؟**
- تأكد أنك على موبايل
- تأكد من وجود HTTPS

### موارد مفيدة:
- 📘 [Vercel Docs](https://vercel.com/docs)
- 📘 [Supabase Docs](https://supabase.com/docs)
- 📘 [React Docs](https://react.dev)

---

## 👨‍💻 المطور

نظام تم تطويره خصيصاً لإدارة المعدات مع تقنيات حديثة.

---

## 📄 الترخيص

هذا المشروع خاص ومملوك بالكامل للشركة.

---

## 🎉 شكراً!

**نظام Technicfile جاهز للاستخدام الفعلي في شركتك!**

للبدء الآن، اتبع الخطوات في: **`QUICK_START_AR.md`** ⚡
