import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../shared/picked_image.dart';

export '../../shared/picked_image.dart';

typedef ReceiptSource = ImageSourceKind;
typedef PickedReceipt = PickedImage;
typedef PickReceipt = PickImage;

final Provider<PickImage> receiptPickerProvider = imagePickerProvider;
