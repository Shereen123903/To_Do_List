
abstract class CategoryState {
  final int selectedIndex;


  CategoryState({required this.selectedIndex,});
}
class IntialCategory extends CategoryState{
  IntialCategory({ super.selectedIndex=0, });
  
}
class ChangeCategory extends CategoryState{
  

  ChangeCategory({required super.selectedIndex,  });

}
