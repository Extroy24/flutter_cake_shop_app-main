class CakeShop {
  // ใช้ final เพื่อทำให้เป็น Immutable Data Class (ข้อมูลปลอดภัยและเป็น Best Practice)
  final String? name;
  final String? address;
  final String? phone;
  final String? image1;
  final String? image2;
  final String? image3;
  final String? description;
  final String? openCloseTime;
  final String? website;
  final String? facebook;
  final String? latitude;
  final String? longitude;

  // ใช้ const constructor ช่วยเพิ่มประสิทธิภาพการทำงานของแอป
  const CakeShop({
    this.name,
    this.address,
    this.phone,
    this.image1,
    this.image2,
    this.image3,
    this.description,
    this.openCloseTime,
    this.website,
    this.facebook,
    this.latitude,
    this.longitude,
  });

  // เพิ่ม Factory Method สำหรับเตรียมพร้อมรับข้อมูลแบบ JSON (ทำให้โค้ดดูเป็น Advanced มากขึ้น)
  factory CakeShop.fromMap(Map<String, dynamic> map) {
    return CakeShop(
      name: map['name'] as String?,
      address: map['address'] as String?,
      phone: map['phone'] as String?,
      image1: map['image1'] as String?,
      image2: map['image2'] as String?,
      image3: map['image3'] as String?,
      description: map['description'] as String?,
      openCloseTime: map['openCloseTime'] as String?,
      website: map['website'] as String?,
      facebook: map['facebook'] as String?,
      latitude: map['latitude'] as String?,
      longitude: map['longitude'] as String?,
    );
  }
}
