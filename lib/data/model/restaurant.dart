class Restaurant {
  String id;
  String name;
  String description;
  String city;
  String address;
  String pictureId;
  List<Category> categories;
  Menu menu;
  double rating;
  List<CustomerReview> customerReview;
  int favorite;

  Restaurant({
    required this.id,
    required this.name,
    required this.description,
    required this.city,
    required this.address,
    required this.pictureId,
    required this.categories,
    required this.menu,
    required this.rating,
    required this.customerReview,
    required this.favorite,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) {
    return Restaurant(
      id: json["id"] ?? "",
      name: json["name"] ?? "",
      description: json["description"] ?? "",
      city: json["city"] ?? "",
      address: json["address"] ?? "",
      pictureId: json["pictureId"] ?? "",
      categories: List<Category>.from(
        json["categories"]?.map((x) => Category.fromJson(x)) ?? [],
      ),
      menu: json["menus"] != null
          ? Menu.fromJson(json["menus"])
          : Menu(foods: [], drinks: []),
      customerReview: List<CustomerReview>.from(
        json["customerReviews"]?.map((x) => CustomerReview.fromJson(x)) ?? [],
      ),
      rating: (json["rating"] as num?)!.toDouble(),
      favorite: json["favorite"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "description": description,
      "city": city,
      "address": address,
      "pictureId": pictureId,
      "categories": List<dynamic>.from(categories.map((x) => x.toJson())),
      "menus": menu.toJson(),
      "rating": rating,
      "customerReviews": List<dynamic>.from(
        customerReview.map((x) => x.toJson()),
      ),
      "favorite": favorite,
    };
  }
}

class Category {
  String name;

  Category({required this.name});

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(name: json["name"] ?? "");
  }

  Map<String, dynamic> toJson() {
    return {"name": name};
  }
}

class CustomerReview {
  String name;
  String review;
  String date;

  CustomerReview({
    required this.name,
    required this.review,
    required this.date,
  });

  factory CustomerReview.fromJson(Map<String, dynamic> json) {
    return CustomerReview(
      name: json["name"] ?? "",
      review: json["review"] ?? "",
      date: json["date"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {"name": name, "review": review, "date": date};
  }
}

class Menu {
  List<Category> foods;
  List<Category> drinks;

  Menu({required this.foods, required this.drinks});

  factory Menu.fromJson(Map<String, dynamic> json) {
    return Menu(
      foods: List<Category>.from(
        json["foods"].map((x) => Category.fromJson(x)) ?? [],
      ),
      drinks: List<Category>.from(
        json["drinks"].map((x) => Category.fromJson(x)) ?? [],
      ),
    );
  }

  Map<String, dynamic> toJson() => {
    "foods": List<dynamic>.from(foods.map((x) => x.toJson())),
    "drinks": List<dynamic>.from(drinks.map((x) => x.toJson())),
  };
}
