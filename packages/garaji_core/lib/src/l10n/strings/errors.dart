class ErrorStrings {
  const ErrorStrings._();

  static const Map<String, String> byCode = {
    'VALIDATION': 'البيانات المرسلة غير صحيحة',
    'UNAUTHENTICATED': 'انتهت الجلسة، سجّل الدخول مجدداً',
    'INVALID_CREDENTIALS': 'رقم الهاتف أو كلمة المرور غير صحيحة',
    'FORBIDDEN': 'غير مصرّح لك بهذا الإجراء',
    'ACCOUNT_PENDING': 'حسابك قيد المراجعة',
    'ACCOUNT_SUSPENDED': 'تم إيقاف حسابك مؤقتاً',
    'WALLET_LOCKED': 'محفظتك مقفلة بسبب تجاوز حد المديونية',
    'NOT_FOUND': 'العنصر غير موجود',
    'ALREADY_TAKEN': 'تم قبول الطلب من كابتن آخر',
    'OFFER_EXPIRED': 'انتهى وقت العرض',
    'MODE_LOCKED': 'لا يمكن تغيير الوضع أثناء وجود رحلة نشطة',
    'RIDE_NOT_CANCELLABLE': 'لا يمكن إلغاء الرحلة في هذه المرحلة',
    'SEATS_FULL': 'المقاعد مكتملة',
    'OVERLAP': 'لديك رحلة أخرى في نفس الوقت',
    'INVALID_TRANSITION': 'لا يمكن تنفيذ هذا الإجراء الآن',
    'RIDE_ACTIVE_EXISTS': 'لديك رحلة نشطة بالفعل',
    'ALREADY_ON_TRIP': 'لديك رحلة نشطة بالفعل',
    'ALREADY_RATED': 'سبق تقييم هذه الرحلة',
    'CHAT_CLOSED': 'انتهت الرحلة',
    'CODE_USED': 'الكود مستخدم مسبقاً',
    'ACCOUNT_DELETE_BLOCKED': 'لا يمكن حذف الحساب حالياً',
    'QUOTE_EXPIRED': 'انتهت صلاحية السعر، يرجى إعادة المحاولة',
    'SAME_GOVERNORATE':
        'الرحلات بين المحافظات فقط، اختر وجهة في محافظة أخرى',
    'NO_PRICE_FOR_ROUTE': 'لا يوجد سعر لهذا المسار حالياً',
    'OUTSIDE_SERVICE_AREA': 'الموقع خارج منطقة الخدمة',
    'VEHICLE_NOT_APPROVED': 'المركبة غير معتمدة',
    'VEHICLE_SERVICE_NOT_ALLOWED': 'مركبتك غير مسموح لها بهذا النوع من العمل — راجع الإدارة',
    'INVALID_CODE': 'الرمز غير صحيح',
    'INSUFFICIENT_BALANCE': 'رصيدك غير كافٍ',
    'RATE_LIMITED': 'محاولات كثيرة، حاول بعد قليل',
    'OTP_DELIVERY_FAILED': 'تعذّر إرسال رمز التحقق، حاول مجدداً',
    'GEO_UNAVAILABLE': 'خدمة الخرائط غير متاحة حالياً',
    'SERVER_ERROR': 'حدث خطأ، حاول مجدداً',
  };

  static const Set<String> localTextWins = {'SAME_GOVERNORATE'};

  static const String network = 'لا يوجد اتصال بالإنترنت';
  static const String timeout = 'انتهت مهلة الاتصال، حاول مجدداً';
  static const String unknown = 'حدث خطأ، حاول مجدداً';

  static String of(String? code) =>
      code == null ? unknown : (byCode[code] ?? unknown);
}
