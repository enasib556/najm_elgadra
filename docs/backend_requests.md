# طلبات للباك إند — Najm HR Mobile

حالة الربط (2026-12-05):
- كل مسارات الكولكشن الجديدة (`Najm-HR-Mobile.postman_collection (1).json`) مربوطة في التطبيق.
- العنوان: `https://negm.cusmohub.store/api/v1/`.

## 1. المسارات المربوطة حديثًا

| الميزة | المسار | ملاحظة في التطبيق |
|---|---|---|
| بانتظار توقيعي | `GET me/approvals` · `GET me/approvals/:id` · `POST …/approve` · `POST …/reject` | شاشة جديدة من بلاطة في رئيسية المهندس والمراقب. الأزرار تظهر حسب `canAct`. الرفض يطلب سببًا. |
| فريقي | `GET me/team?scope=site\|all` · `meta.picked` · `POST me/team {userIds}` | الاختيار يُحفظ على الحساب، لا على الجهاز. |
| السيفتي | `GET me/safety/catalog` · `POST me/requests/safety` | الأصناف من المخزن. يُرسل `itemIds` و`projectId`. |
| الإضافيات | `POST me/requests/extras` | بلاطة المراقب تظهر بـ `extras:create` أو `overtime:create`. |
| العمالة المؤجرة | `GET me/rentals` · `POST me/rentals/attendance` · `POST me/rentals/:id/stop` | التحضير بـ `rental_attendance:create`، والإيقاف بـ `rental_workers:create`. |
| المعدات | `GET me/equipment` · `assign` · `status` · `release` | المعدات في `data.skipped` تظهر في رسالة، ثم تُعاد قراءة القائمة. |
| الرسائل | `POST me/inbox` · `GET me/messages` | تبويب «رسائلي» يعرض المرسل وردوده. |
| تفاصيل الطلب | `decision {status, note, at, by, step}` · `attachments[].url` | السبب وصاحب القرار والمرفقات تظهر في تفاصيل الطلب. |
| الإجازة | `reason` اختياري · `substituteId` | يُرسل السبب فقط إذا كُتب. |

## 2. ما زال مطلوبًا من الباك

آخر تحديث للكولكشن (3) غطّى: محادثة الرسائل بلا حد، والرد على «رسائلي»، و`variantOptions` للسيفتي، وعمالة الإيجار في السيفتي، و`data.messageId` و`data.requestId` في الإشعارات. كل هذا مربوط في التطبيق.

- **السيرفر المنشور:** `GET /health` رجّع `502` وقت الفحص (2026-12-07)، يعني السيرفر واقف أو بيعيد التشغيل. بعد ما يرجع:
  - يُرجى التأكد أن `data.routes` فيها المسارات الجديدة، مثلًا `?has=POST /me/messages/:id/reply`.
  - يُرجى التأكد أن `data.storage.publicUrlSet = true`. غير كده روابط المرفقات هترجع على localhost، أو هيفضل `STORAGE_NOT_CONFIGURED`.
- **الحضور اليدوي:** الكولكشن يقول إن الصورة في `attachments`، لكن السيرفر كان يطلب `photo` (`PHOTO_REQUIRED`). التطبيق يرسل الاثنين. يُرجى توحيد الحقل.

## 3. ملاحظات من الاختبار الحي
- يوم الجمعة يوم راحة للمهندس والمراقب، لذلك ترجع البصمة `OFF_DAY`. هذا متوقع.
- حساب الموظف التجريبي سُجّل له حضور وانصراف فعليان أثناء الاختبار (يوم 2026-12-03).

## `GET /me/rentals` — `dupDate` / `dupSite` lock men forever

Seen on 2026-12-13: men carry `dupDate` with old days (2026-12-01, 2026-12-08) while
the screen asks for 2026-12-13, and even with no `projectId` chosen. The collection
says these fields mean "already signed in on **another** site **today**", but they
come back as the last day he was ever recorded anywhere — so once a man is marked
he can never be marked again.

Needed:
- Fill `dupDate` / `dupSite` only when he is recorded on a **different** site inside
  the asked range. Accept `?from=YYYY-MM-DD&to=YYYY-MM-DD` (default today).
- Leave them `null` for the site in `projectId` itself.
- `POST /me/rentals/attendance` should answer 409 naming the day and site if a day
  in the range is already claimed elsewhere — the server, not the phone, is the guard.

The app now locks a man only when `dupDate` falls inside the chosen range and
`dupSite` is not the selected site, and greys out `status: "pending"` men.

## `PUNCH_OUT_TOO_SOON` (done, 2026-12-24)

Wired in the app from both `GET me/punch/context` and the 409 of `POST me/punch/out`:
the button stays off until `allowedAtLabel`, and the gate is asked again by itself after `remainingMinutes`.

To confirm: the app calls `me/punch/context` without `?movement=out` (the server picks the movement).
`minimumStay` must be checked then too, otherwise the man only learns he is early after taking the photo.
