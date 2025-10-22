class Pizza {
  int id = 0;
  String pizzaName = '';
  String description = '';
  double price = 0;
  String imageUrl = '';

  // Constructor that converts JSON to Pizza object
  Pizza.fromJson(Map<String, dynamic> json) {
    this.id = json['id'];
    this.pizzaName = json['pizzaName'];
    this.description = json['description'];
    this.price = json['price'];
    this.imageUrl = json['imageUrl'];
  }
}
