class Horse {
  String breed;
  int weight;
  String image;

  Horse(this.breed, this.weight, this.image);

  @override
  String toString() {
    return '$breed ($weight kg)';
  }
}

List<Horse> horses = [
  Horse('Arabian', 450, 'assets/images/arabian.png'),
  Horse('Thoroughbred', 500, 'assets/images/thoroughbred.png'),
  Horse('Quarter Horse', 530, 'assets/images/quarter_horse.png'),
  Horse('Pony', 280, 'assets/images/pony.png'),
  Horse('Draft Horse', 850, 'assets/images/draft_horse.png'),
];
