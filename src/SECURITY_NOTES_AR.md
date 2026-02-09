# 🔒 ملاحظات الأمان - نظام Technicfile

## ⚠️ مهم جداً - اقرأ هذا!

---

## 1️⃣ بيانات الاعتماد الحالية (Demo Credentials)

### 🚨 **تحذير:**

حالياً، النظام يستخدم بيانات وهمية:

```javascript
// في App.tsx
const FAKE_USERS = {
  user: { password: 'user123', role: 'user' },
  admin: { password: 'admin123', role: 'admin' },
};
```

### ⚠️ **يجب تغييرها قبل الاستخدام الفعلي!**

---

## 🔐 كيفية تغيير كلمات المرور:

### الطريقة السريعة (للبدء):

افتح `/App.tsx` وغيّر:

```javascript
const FAKE_USERS = {
  user: { password: 'كلمة_مرور_قوية_هنا', role: 'user' },
  admin: { password: 'كلمة_مرور_قوية_جداً_هنا', role: 'admin' },
};
```

**💡 نصيحة:** استخدم كلمات مرور قوية مثل:
- `Tech@2024#Secure!User`
- `Adm1n$Str0ng&P@ssw0rd`

ثم ارفع التحديث:
```bash
git add .
git commit -m "تحديث كلمات المرور"
git push
```

---

## 2️⃣ مفاتيح Supabase

### الملف: `/utils/supabase/info.tsx`

```typescript
export const projectId = 'vopzvbvsdqyokdvlnqhz';
export const publicAnonKey = 'eyJhbGc...';
```

### ✅ **هل هذا آمن؟**

**نعم!** هذه المفاتيح مصممة لتكون عامة (Public).

**Public Anon Key:**
- ✅ آمن للاستخدام في Frontend
- ✅ محمي بـ Row Level Security (RLS) في Supabase
- ✅ له صلاحيات محدودة فقط

### ⚠️ **ما يجب حمايته:**

**Service Role Key:**
- ❌ **لا تضعه في Frontend أبداً!**
- ✅ موجود فقط في Backend (Supabase Functions)
- ✅ آمن لأنه في السيرفر فقط

---

## 3️⃣ أمان قاعدة البيانات

### KV Store:

```
Table: kv_store_c3210e8f
```

### ✅ محمية بواسطة:
1. **Authentication** - يجب تسجيل دخول
2. **Row Level Security** - صلاحيات محدودة
3. **Service Role** - للأدمن فقط

---

## 4️⃣ HTTPS / SSL

### ✅ تلقائي في Vercel:

- جميع الاتصالات مشفرة
- SSL Certificate مجاني
- لا حاجة لإعدادات إضافية

---

## 5️⃣ توصيات الأمان للاستخدام الفعلي:

### 🔒 **يجب فعله:**

#### 1. **تغيير كلمات المرور:**
❌ `user123` / `admin123`
✅ كلمات مرور قوية ومعقدة

#### 2. **إضافة المزيد من المستخدمين:**
حالياً هناك مستخدم واحد فقط. يمكن�� إضافة المزيد:

```javascript
const FAKE_USERS = {
  user: { password: 'password1', role: 'user', name: 'محمد' },
  user2: { password: 'password2', role: 'user', name: 'فاطمة' },
  admin: { password: 'adminpass', role: 'admin', name: 'أحمد' },
  admin2: { password: 'admin2pass', role: 'admin', name: 'سارة' },
};
```

#### 3. **تفعيل CORS Restrictions:**
في `/supabase/functions/server/index.tsx`، يمكنك تحديد النطاقات المسموحة:

```typescript
app.use('*', cors({
  origin: ['https://your-domain.com'], // فقط موقعك
  credentials: true,
}));
```

#### 4. **Rate Limiting:**
لمنع الهجمات، يمكنك إضافة حد لعدد الطلبات:

```typescript
// مثال بسيط
const requestCounts = new Map();

app.use('*', async (c, next) => {
  const ip = c.req.header('x-forwarded-for');
  const count = requestCounts.get(ip) || 0;
  
  if (count > 100) { // 100 طلب في الساعة
    return c.json({ error: 'Too many requests' }, 429);
  }
  
  requestCounts.set(ip, count + 1);
  await next();
});
```

---

## 6️⃣ حماية بيانات المعدات:

### ✅ ما هو محمي:

1. **CSV Data:**
   - مخزنة في Supabase KV Store
   - محمية بـ Service Role Key
   - لا يمكن الوصول إليها إلا عبر API

2. **QR Codes:**
   - تحتوي فقط على رقم Serial
   - لا تحتوي على معلومات حساسة

3. **Search Results:**
   - تظهر فقط للمستخدمين المسجلين

---

## 7️⃣ Backup (النسخ الاحتياطي):

### 🔄 **استراتيجية Backup:**

#### 1. **Code Backup:**
✅ موجود في GitHub تلقائياً

#### 2. **Database Backup:**

**يدوي:**
```bash
# تصدير جميع البيانات
curl "https://vopzvbvsdqyokdvlnqhz.supabase.co/functions/v1/make-server-c3210e8f/equipment/all" \
  -H "Authorization: Bearer YOUR_ANON_KEY" \
  > backup-$(date +%Y%m%d).json
```

**تلقائي (في Supabase Dashboard):**
- Database → Backups
- يحتفظ بنسخ يومية (في الخطة المدفوعة)

#### 3. **CSV Backup:**
احتفظ بنسخة من ملف CSV الأصلي في مكان آمن!

---

## 8️⃣ مراقبة الأمان:

### في Vercel:

1. **Access Logs:**
   - Settings → Logs
   - شاهد من يدخل الموقع

2. **Error Tracking:**
   - تحقق من الأخطاء المشبوهة

### في Supabase:

1. **Database Activity:**
   - Logs → شاهد جميع الاستعلامات
   - تحقق من أي نشاط غريب

2. **Authentication Logs:**
   - Auth → Users → Logs

---

## 9️⃣ في حالة اخت��اق (Emergency):

### 🚨 خطوات فورية:

#### 1. **غيّر جميع كلمات المرور:**
```javascript
// في App.tsx
const FAKE_USERS = {
  user: { password: 'NEW_PASSWORD_1', ... },
  admin: { password: 'NEW_PASSWORD_2', ... },
};
```

#### 2. **أعد تعيين Supabase Keys:**
- Supabase Dashboard → Settings → API
- "Reset database password"
- "Generate new anon key"

#### 3. **تحقق من البيانات:**
- راجع جميع البيانات في KV Store
- تأكد من عدم وجود تعديلات غير مصرح بها

#### 4. **راجع Access Logs:**
- Vercel Logs
- Supabase Logs
- حدد IP المشبوهة

#### 5. **أضف IP Blocking:**
في Vercel أو Cloudflare، امنع IP المشبوهة.

---

## 🔟 توصيات إضافية:

### ✅ **قوي الأمان أكثر:**

#### 1. **Two-Factor Authentication (2FA):**
للترقية لنظام أكثر أماناً، استخدم Supabase Auth:

```typescript
// بدلاً من FAKE_USERS
import { createClient } from '@supabase/supabase-js';
const supabase = createClient(url, key);

// تسجيل دخول حقيقي
const { data, error } = await supabase.auth.signInWithPassword({
  email: 'user@company.com',
  password: 'password'
});
```

#### 2. **Session Timeout:**
أضف timeout للجلسة:

```javascript
// في App.tsx
useEffect(() => {
  const timeout = setTimeout(() => {
    handleLogout(); // تسجيل خروج تلقائي بعد ساعة
  }, 60 * 60 * 1000); // 1 ساعة
  
  return () => clearTimeout(timeout);
}, [user]);
```

#### 3. **Audit Trail:**
سجّل جميع العمليات:

```typescript
// عند كل عملية بحث
await kv.set(`audit:${Date.now()}`, {
  user: username,
  action: 'search',
  query: searchQuery,
  timestamp: new Date().toISOString()
});
```

---

## 📊 Checklist الأمان:

### قبل الاستخدام الفعلي:

- [ ] ✅ غيّرت كلمات المرور
- [ ] ✅ أضفت المزيد من المستخدمين
- [ ] ✅ احتفظت بنسخة backup من CSV
- [ ] ✅ اختبرت جميع الميزات
- [ ] ✅ تحققت من أن HTTPS يعمل
- [ ] ✅ راجعت Supabase RLS policies
- [ ] ✅ شاهدت Logs لأول أسبوع

### للصيانة الدورية:

- [ ] ✅ راجع Logs أسبوعياً
- [ ] ✅ عمل Backup شهري للبيانات
- [ ] ✅ حدّث كلمات المرور كل 3 أشهر
- [ ] ✅ راجع Access Logs للتأكد من عدم وجود نشاط مشبوه

---

## 🎯 الخلاصة:

### ✅ **النظام آمن للاستخدام** إذا:

1. ✅ غيّرت كلمات المرور الافتراضية
2. ✅ ��ستخدمت HTTPS (تلقائي في Vercel)
3. ✅ راجعت Logs بانتظام
4. ✅ احتفظت بـ Backups

### ⚠️ **للأمان الإضافي:**

- نقل من FAKE_USERS إلى Supabase Auth
- إضافة 2FA
- Rate Limiting
- IP Whitelisting

---

## 📞 موارد إضافية:

- **OWASP Security:** https://owasp.org/www-project-top-ten/
- **Supabase Security:** https://supabase.com/docs/guides/auth
- **Vercel Security:** https://vercel.com/docs/security

---

**🔒 الأمان أولاً! احمِ بياناتك وبيانات شركتك!**
