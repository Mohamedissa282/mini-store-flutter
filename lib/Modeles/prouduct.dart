class Prouduct {
  final int id;
  final String title, subTitle, description, image;

  Prouduct({
    required this.id,
    required this.title,
    required this.subTitle,
    required this.description,
    required this.image,
  });
}

List<Prouduct> products = [
  Prouduct(
    id: 1,
    title: "Airpord",
    subTitle: "Iphone 7 pro max",
    description:
        "MOBILE efficace avec derniere modele la batterie est tres cool",
    image: "images/airpord.png",
  ),
  Prouduct(
    id: 2,
    title: "Camera",
    subTitle: "Iphone 7 pro max",
    description:
        "MOBILE efficace avec derniere modele la batterie est tres cool",
    image: "images/camera.png",
  ),
  Prouduct(
    id: 3,
    title: "PC",
    subTitle: "Iphone 7 pro max",
    description:
        "MOBILE efficace avec derniere modele la batterie est tres cool",
    image: "images/pc.png",
  ),
];
