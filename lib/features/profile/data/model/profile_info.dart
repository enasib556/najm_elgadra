import 'package:hr/core/networking/api_guard.dart';

/// One custody item (`me/custody`).
class CustodyItem {
  final String name;
  final String? serial;

  const CustodyItem(this.name, this.serial);

  factory CustodyItem.fromJson(Map<String, dynamic> j) =>
      CustodyItem((j['item'] ?? '').toString(), j['serial'] as String?);
}

/// One personal document (`me/documents`).
class DocumentItem {
  final String type;
  final String? number;
  final String? expiry;
  final int? daysLeft;
  final bool expired;

  const DocumentItem({required this.type, this.number, this.expiry, this.daysLeft, this.expired = false});

  factory DocumentItem.fromJson(Map<String, dynamic> j) => DocumentItem(
    type: (j['type'] ?? '').toString(),
    number: j['number'] as String?,
    expiry: j['expiryKey'] as String?,
    daysLeft: (j['daysLeft'] as num?)?.toInt(),
    expired: j['expired'] == true,
  );
}

/// Custody + documents shown under the profile.
class ProfileExtras {
  final List<CustodyItem> custody;
  final List<DocumentItem> documents;

  const ProfileExtras({this.custody = const [], this.documents = const []});

  static List<CustodyItem> custodyFrom(Object? d) => objs(obj(d)['items']).map(CustodyItem.fromJson).toList();

  static List<DocumentItem> documentsFrom(Object? d) => objs(obj(d)['documents']).map(DocumentItem.fromJson).toList();
}
