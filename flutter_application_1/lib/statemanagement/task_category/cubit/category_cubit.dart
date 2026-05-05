import 'package:flutter_bloc/flutter_bloc.dart';

import 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState>{
  CategoryCubit():super(IntialCategory());
  void changeCategory(int index ){
    emit(ChangeCategory(selectedIndex: index,));
  } 
   
 
  
  
  
}


