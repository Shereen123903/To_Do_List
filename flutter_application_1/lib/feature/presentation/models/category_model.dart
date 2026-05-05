
class CategoryModel {
  final String name;
  final int id;

  CategoryModel({required this.name, required this.id});
}

List<CategoryModel> categoryList = [
  CategoryModel(name: 'All', id: 0),
  CategoryModel(name: 'Completed', id: 1),
  CategoryModel(name: 'pending', id: 2),
];
