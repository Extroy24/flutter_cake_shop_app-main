import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_cake_shop_app/views/cake_shop_detail_ui.dart';
import 'package:flutter_cake_shop_app/models/case_shop.dart';

class CakeShopListUi extends StatefulWidget {
  const CakeShopListUi({super.key});

  @override
  State<CakeShopListUi> createState() => _CakeShopListUiState();
}

class _CakeShopListUiState extends State<CakeShopListUi> {
  final List<String> _promoBanners = [
    'assets/images/ck01.png',
    'assets/images/ck02.png',
    'assets/images/ck03.png',
    'assets/images/ck04.png',
    'assets/images/ck05.png',
    'assets/images/ck06.png',
    'assets/images/ck07.png',
  ];

  final List<CakeShop> _shopDatabase = [
    CakeShop(
      name: 'Yellow Spoon Pastry',
      address: 'โครงการเอกมัย คอมเพล็กซ์ (ระหว่างเอกมัย 19 และ 21)',
      phone: '0854822842',
      image1: 's11.jpg',
      image2: 's12.jpg',
      image3: 's13.jpg',
      description: 'คาเฟ่ขนมหวานที่มีเบเกอรี่โฮมเมดสูตรน้ำตาลน้อย...',
      openCloseTime: 'ทุกวัน 10.00-20.00 น.',
      website: 'https://www.yellowspoonpastry.com/',
      facebook: 'https://www.facebook.com/yspastry',
      latitude: '13.736634',
      longitude: '100.587512',
    ),
    CakeShop(
      name: 'Vista Cafe by Verasu',
      address: 'อาคารวีรสุ ถนนวิทยุ',
      phone: '022548100',
      image1: 's21.jpg',
      image2: 's22.jpg',
      image3: 's23.jpg',
      description:
          'Vista Cafe by Verasu ร้านเบเกอรี่เพื่อคนรักสุขภาพอย่างแท้จริง...',
      openCloseTime: 'ทุกวัน 09.00-19.00 น',
      website: 'http://www.vistacafe.co.th/',
      facebook: 'https://www.facebook.com/vistacafe',
      latitude: '13.7403',
      longitude: '100.547417',
    ),
    CakeShop(
      name: 'Sweet Spell',
      address: 'สี่แยกเหม่งจ๋าย ประชาอุทิศ19',
      phone: '0846666828',
      image1: 's31.jpg',
      image2: 's32.jpg',
      image3: 's33.jpg',
      description:
          'ร้านเค้กเล็กๆ ที่ความอร่อยไม่เล็ก เปิดบริการครั้งแรกเมื่อปี 2009...',
      openCloseTime: 'ทุกวัน 10.00-20.00 น. \n(หยุดทุกวันที่ 15 ของเดือน)',
      website: 'http://www.sweetspell.com/dessert-menu/',
      facebook: 'https://www.facebook.com/sweetspellcafe',
      latitude: '13.771741',
      longitude: '100.586662',
    ),
    CakeShop(
      name: 'Larna House',
      address: 'พัฒนาการ 61',
      phone: '023215995',
      image1: 's41.jpg',
      image2: 's42.jpg',
      image3: 's43.jpg',
      description: 'คิดถึงเค้กช็อกโกแลต ต้องนึกถึง Larna House...',
      openCloseTime: 'ทุกวัน 09.00-21.00 น.',
      website: 'https://larnahouse.com/',
      facebook: 'https://www.facebook.com/%20larnahouse',
      latitude: '13.730245',
      longitude: '100.658385',
    ),
    CakeShop(
      name: 'I bake & You take',
      address: 'วิภาวดีรังสิต 60',
      phone: '0934499447',
      image1: 's51.jpg',
      image2: 's52.jpg',
      image3: 's53.jpg',
      description: 'ร้านเค้กโฮมเมดสูตรดั้งเดิมต้นตำรับฝรั่งเศส...',
      openCloseTime: 'ทุกวัน 07.30-19.30 น.',
      website: 'https://ibakeyoutake.com/',
      facebook: 'https://www.facebook.com/Ibakeyoutakebysine',
      latitude: '13.864575',
      longitude: '100.5823',
    ),
    CakeShop(
      name: 'Coffee bean by dao',
      address: 'ชั้น G สยามพารากอน',
      phone: '026109702',
      image1: 's61.jpg',
      image2: 's62.jpg',
      image3: 's63.jpg',
      description: 'Coffee bean by dao ร้านเค้กแสนอร่อย...',
      openCloseTime: 'ทุกวัน 10.00-22.00 น.',
      website: 'http://www.coffeebeans.co.th/',
      facebook: 'https://www.facebook.com/CoffeeBeansbyDao',
      latitude: '13.7469267',
      longitude: '100.5349883',
    ),
    CakeShop(
      name: 'Bake Ministry',
      address: 'สุขุมวิท 26',
      phone: ' 0891540474',
      image1: 's71.jpg',
      image2: 's72.jpg',
      image3: 's73.jpg',
      description: 'ร้านเค้กสไตล์โฮมเมดที่เริ่มจาก Made to order...',
      openCloseTime: '10.00-18.00 น. \n(หยุดวันอาทิตย์)',
      website: 'http://www.bakeministry.net/',
      facebook: 'https://www.facebook.com/bakeministry',
      latitude: '13.7281129',
      longitude: '100.5705757',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.pinkAccent,
        title: const Text(
          'Explore Sweet Shops',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 15),
            CarouselSlider.builder(
              itemCount: _promoBanners.length,
              options: CarouselOptions(
                height: 180,
                autoPlay: true,
                enlargeCenterPage: true,
                viewportFraction: 0.85,
                autoPlayInterval: const Duration(seconds: 3),
              ),
              itemBuilder: (context, index, realIndex) {
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15.0),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 5,
                        spreadRadius: 1,
                      )
                    ],
                    image: DecorationImage(
                      image: AssetImage(_promoBanners[index]),
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 15),
            Expanded(
              child: ListView.builder(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                itemCount: _shopDatabase.length,
                itemBuilder: (context, index) {
                  final shop = _shopDatabase[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 15.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                    elevation: 3,
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(10.0),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                CakeShopDetailUi(cakeShopData: shop),
                          ),
                        );
                      },
                      leading: Hero(
                        tag: 'shop_img_${shop.name}',
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10.0),
                          child: Image.asset(
                            'assets/images/${shop.image1!}',
                            width: 70,
                            height: 70,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      title: Text(
                        shop.name ?? 'Unknown Shop',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Text(
                          '📞 ${shop.phone}',
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.pinkAccent,
                        size: 18,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
