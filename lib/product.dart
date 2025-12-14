import 'package:flutter/material.dart';

// === 1. MÔ HÌNH DỮ LIỆU (PRODUCT MODEL) - ĐÃ LOẠI BỎ CATEGORY ===
class Product {
  final String title;
  final String price;
  final String image;
  final double rating;
  final int reviews;
  // Đã bỏ final String category;

  const Product({
    required this.title,
    required this.price,
    required this.image,
    required this.rating,
    required this.reviews,
    // Đã bỏ required this.category,
  });
}

// === 2. DỮ LIỆU GIẢ (DUMMY DATA) - ĐÃ LOẠI BỎ CATEGORY ===
final List<Product> dummyProducts = [
  const Product(
    title: 'Yeokou Men Casual Slim Full Zip Thick Knitted Cardigan Sweaters with Pockets',
    price: '\$31.59',
    image: 'https://m.media-amazon.com/images/I/91-q0vMA3vL._AC_SY500_.jpg',
    rating: 4.4, 
    reviews: 120, 
    // Đã bỏ category: 'Áo Len & Áo Khoác',
  ),
  const Product(
    title: 'JMIERR Mens Cable Knit Pullover Sweater Casual Long Sleeve Stand Collar Button Knitted Sweaters',
    price: '\$45.99',
    image: 'https://m.media-amazon.com/images/I/81AARXiGz5L._AC_SY500_.jpg',
    rating: 4.6, 
    reviews: 1020, 
    // Đã bỏ category: 'Áo Len Nam',
  ),
  const Product(
    title: "Amazon Essentials Mens Long-Sleeve Crewneck Sweater, 100% Cotton, Big & Tall Options Available",
    price: '\$23.90',
    image: 'https://m.media-amazon.com/images/I/91nG7tYFJ4L._AC_SX425_.jpg',
    rating: 4.5, 
    reviews: 700, 
    // Đã bỏ category: 'Áo Thun Dài Tay',
  ),
  const Product(
    title: 'Legendary Whitetails Mens Quilted Canvas Vest Zip Up Heavy Duty Water-Repellent Finish',
    price: '\$69.99',
    image: 'https://m.media-amazon.com/images/I/71JBhPLbymL._AC_SY500_.jpg',
    rating: 4.6, 
    reviews: 500, 
    // Đã bỏ category: 'Áo Ghi Lê Nam',
  ),
  const Product(
    title: 'ARIAT mens Hybrid Low Boy Western Boot', 
    price: '\$159.44',
    image: 'https://m.media-amazon.com/images/I/61-9repcCmL._AC_SY500_.jpg',
    rating: 4.6, 
    reviews: 100, 
    // Đã bỏ category: 'Giày Cao Bồi',
  ),
  const Product(
    title: 'Ariat Mens Booker Ultra Square Toe 6in Black Deertan Top Pull On',
    price: '\$119.96',
    image: 'https://m.media-amazon.com/images/I/51iLxRa19KL._AC_SY500_.jpg',
    rating: 4.1, 
    reviews: 145, 
    // Đã bỏ category: 'Giày Tây',
  ),
];

// === 3. WIDGET CHÍNH ===
class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "DANH SÁCH SẢN PHẨM",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount: dummyProducts.length,
          itemBuilder: (context, index) {
            final product = dummyProducts[index];
            return _buildProductCard(product); 
          },
        ),
      ),
    );
  }

  // Hàm xây dựng Thẻ Sản phẩm (Product Card) mới theo bố cục ngang (Row)
  Widget _buildProductCard(Product product) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12.0),
      elevation: 4.0, 
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0), 
      ),
      child: InkWell(
        onTap: () {
          debugPrint('Đã chọn sản phẩm: ${product.title}');
        },
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Cột Hình ảnh (Bên trái)
              SizedBox(
                width: 80.0, // Chiều rộng cố định cho hình ảnh
                height: 80.0, // Chiều cao cố định
                child: Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: Image.network(
                      product.image,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.image_not_supported, color: Colors.grey);
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12.0),

              // 2. Cột Nội dung (Bên phải)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Tên sản phẩm
                    Text(
                      product.title,
                      maxLines: 2, 
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14.0,
                      ),
                    ),
                    const SizedBox(height: 4.0),

                    // Giá sản phẩm (Tiền)
                    Text(
                      product.price,
                      style: const TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 16.0,
                      ),
                    ),
                    const SizedBox(height: 4.0),

                    // Rating và Nút "Xem Chi Tiết"
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Rating
                        Row(
                          children: [
                            const Icon(
                              Icons.star,
                              color: Colors.amber, 
                              size: 16.0,
                            ),
                            const SizedBox(width: 4.0),
                            Text(
                              '${product.rating} (${product.reviews} đánh giá)',
                              style: TextStyle(
                                fontSize: 12.0,
                                color: Colors.grey[800],
                              ),
                            ),
                          ],
                        ),
                        
                        // Nút "Xem Chi Tiết"
                        OutlinedButton(
                          onPressed: () {
                            debugPrint('Xem chi tiết ${product.title}');
                          },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.purple, 
                            side: const BorderSide(color: Colors.purple), 
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20.0), // Bo tròn nút
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
                          ),
                          child: const Text(
                            'Xem Chi Tiết',
                            style: TextStyle(fontSize: 12.0),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// === 4. HÀM MAIN ĐỂ CHẠY ỨNG DỤNG ===
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'E-commerce Product List',
      home: ProductListScreen(),
    );
  }
}