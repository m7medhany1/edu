# تقرير إصلاح إعداد EduQuality

هذه نسخة منفصلة مبنية على أرشيف المشروع المرفوع. لم تُجرَ أي تغييرات على مستودع GitHub الأصلي.

## الإصلاحات
- تصحيح مصادر CMake لتشير إلى ملفات C++ الموجودة في جذر المستودع.
- إضافة هدفي اختبارات CTest لـ `unit.cc` و`ai_logic_test.cc`.
- توحيد إعداد Codespaces في `.devcontainer/devcontainer.json` وإزالة ملف `devcontainer.json` المكرر من الجذر.
- جعل إعداد Codespaces يطبق ملفات SQL الأربعة بالترتيب مع إيقاف التنفيذ عند فشل الهجرة.
- جعل `setup.sh` في الجذر مدخلاً لإعداد Codespaces بدلاً من تكرار خطوات التثبيت.
- توفير `static/css/style.css` لأن HTML يطلب `/css/style.css` والخادم يقدم مجلد `static`.
- تصحيح Dockerfile لنسخ ملفات المشروع الفعلية من الجذر وملفات static.
- تصحيح Docker Compose ليربط ملفات SQL الأربعة بالترتيب.
- نقل CI إلى `.github/workflows/ci.yml` وتصحيح مسارات البناء والاختبارات والهجرات والـ mock.
- تحديث مسارات README لتطابق هيكل الملفات الفعلي.

## ما لم يتم إثباته بعد
- لم يُنفذ بناء C++ فعلي داخل Codespaces أو Docker في هذه البيئة.
- لم تُنفذ اختبارات PostgreSQL وHTTP end-to-end؛ نجاحها يتطلب بيئة Ubuntu بها Drogon وPostgreSQL.
- ملفات SQL في PostgreSQL container تُنفذ تلقائياً عند إنشاء volume جديد فقط؛ إذا كان لديك volume قديم فلن يعاد تشغيل ملفات init تلقائياً.
- بيانات الدخول في Compose مخصصة للتطوير المحلي فقط، ويجب تغييرها قبل أي نشر حقيقي.

## التشغيل في Codespaces
بعد فتح النسخة في Codespaces انتظر انتهاء `postCreateCommand`، ثم شغّل:

```bash
./build/eduquality
```

افتح المنفذ 8080. بعد إعادة تشغيل Codespace قد تحتاج إلى تشغيل PostgreSQL مجدداً:

```bash
sudo service postgresql start
./build/eduquality
```

## التشغيل باستخدام Docker Compose

```bash
docker compose up --build
```

للتطوير فقط، حساب المدير الافتراضي هو `admin@eduquality.local` وكلمة مروره `ChangeMe-12345`، ويمكن استبدالهما بمتغيري `ADMIN_EMAIL` و`ADMIN_PASSWORD`.
