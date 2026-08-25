class ProductModel {
  final String id;
  final String name;
  final double price;

  ProductModel({required this.id, required this.name, required this.price});
}

List<ProductModel> products = [
  ProductModel(id: '1', name: 'Product 1', price: 10.0),
  ProductModel(id: '2', name: 'Product 2', price: 20.0),
  ProductModel(id: '3', name: 'Product 3', price: 30.0),
  ProductModel(id: '4', name: 'Product 4', price: 40.0),
  ProductModel(id: '5', name: 'Product 5', price: 50.0),
];
