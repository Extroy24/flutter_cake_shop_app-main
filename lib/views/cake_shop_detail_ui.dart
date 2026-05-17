import 'package:flutter/material.dart';
import 'package:flutter_cake_shop_app/models/case_shop.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class CakeShopDetailUi extends StatefulWidget {
  final CakeShop? cakeShopData;

  const CakeShopDetailUi({super.key, this.cakeShopData});

  @override
  State<CakeShopDetailUi> createState() => _CakeShopDetailUiState();
}

class _CakeShopDetailUiState extends State<CakeShopDetailUi> {
  Future<void> _dialNumber(String phone) async {
    final Uri callUri = Uri(scheme: 'tel', path: phone);
    if (await canLaunchUrl(callUri)) {
      await launchUrl(callUri);
    }
  }

  Future<void> _openExternalLink(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.pinkAccent, size: 22),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final shop = widget.cakeShopData;
    if (shop == null)
      return const Scaffold(body: Center(child: Text("No Data")));

    final double lat = double.tryParse(shop.latitude ?? '0') ?? 0;
    final double lng = double.tryParse(shop.longitude ?? '0') ?? 0;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          shop.name ?? 'Shop Details',
          style:
              const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gallery Section
            Container(
              height: 220,
              width: double.infinity,
              color: Colors.grey[200],
              child: Hero(
                tag: 'shop_img_${shop.name}',
                child: Image.asset(
                  'assets/images/${shop.image1!}',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _buildThumbnail(shop.image2!),
                  const SizedBox(width: 10),
                  _buildThumbnail(shop.image3!),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle('รายละเอียดร้าน', Icons.storefront),
                  Text(
                    shop.description ?? '-',
                    style: const TextStyle(height: 1.5, color: Colors.black87),
                  ),
                  const Divider(height: 30, thickness: 1),
                  _buildSectionTitle('พิกัดที่ตั้ง', Icons.location_on),
                  Text(
                    shop.address ?? '-',
                    style: const TextStyle(height: 1.5, color: Colors.black87),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: () => _dialNumber(shop.phone ?? ''),
                      icon: const Icon(Icons.call, color: Colors.white),
                      label: Text(
                        'โทรติดต่อ: ${shop.phone}',
                        style:
                            const TextStyle(fontSize: 16, color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    child: Column(
                      children: [
                        ListTile(
                          onTap: () => _openExternalLink(shop.website ?? ''),
                          leading: const Icon(FontAwesomeIcons.globe,
                              color: Colors.blue),
                          title: const Text('เว็บไซต์ร้าน'),
                          trailing: const Icon(Icons.open_in_new, size: 18),
                        ),
                        const Divider(height: 1),
                        ListTile(
                          onTap: () => _openExternalLink(shop.facebook ?? ''),
                          leading: const Icon(FontAwesomeIcons.facebook,
                              color: Colors.blueAccent),
                          title: const Text('Facebook Page'),
                          trailing: const Icon(Icons.open_in_new, size: 18),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 25),
                  _buildSectionTitle('แผนที่', Icons.map),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: SizedBox(
                      height: 250.0,
                      child: FlutterMap(
                        options: MapOptions(
                          initialCenter: LatLng(lat, lng),
                          initialZoom: 15.0,
                        ),
                        children: [
                          TileLayer(
                            urlTemplate:
                                'https://{s}.google.com/vt/lyrs=m,h&x={x}&y={y}&z={z}&hl=th&gl=TH',
                            subdomains: const ['mt0', 'mt1', 'mt2', 'mt3'],
                          ),
                          MarkerLayer(
                            markers: [
                              Marker(
                                point: LatLng(lat, lng),
                                child: GestureDetector(
                                  onTap: () {
                                    final String mapUrl =
                                        'https://www.google.com/maps/search/?api=1&query=$lat,$lng';
                                    _openExternalLink(mapUrl);
                                  },
                                  child: const Icon(
                                    Icons.location_pin,
                                    color: Colors.redAccent,
                                    size: 45.0,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildThumbnail(String imgName) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.asset(
        'assets/images/$imgName',
        width: 140,
        height: 90,
        fit: BoxFit.cover,
      ),
    );
  }
}
