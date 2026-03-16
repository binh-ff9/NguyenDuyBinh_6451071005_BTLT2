import '../models/product_model.dart';

ProductModel getProductDetail() {
  return ProductModel(
    name: 'Premium Coffee Master',
    price: 149.99,
    description:
        'Experience the art of coffee making with the Premium Coffee Master. Brew rich, barista-quality coffee at home. It features a programmable timer, stainless steel carafe, and sleek design. Perfect for your morning routine. Enjoy professional results with every cup.',
    imageUrl:
        'https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?q=80&w=600&auto=format&fit=crop', // Link ảnh máy pha cà phê thật
  );
}
