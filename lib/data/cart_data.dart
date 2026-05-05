class CartData {
  static List<Map<String, String>> cartItems = [];

  static void addItem(String name, String price, String image) {
    cartItems.add({
      "name": name,
      "price": price,
      "image": image,
    });
  }
}