import 'package:news_app/model/categorymodel.dart';

List<Categorymodel> getcategories(){
  List<Categorymodel> category=[];
  Categorymodel categoryModel= new Categorymodel();

  categoryModel.categoryName="Business";
  categoryModel.image="images/business.jpg";
  category.add(categoryModel);
  categoryModel = Categorymodel();

  categoryModel.categoryName="Entertainment";
  categoryModel.image="images/entertainment.jpg";
  category.add(categoryModel);
  categoryModel = Categorymodel();

  categoryModel.categoryName="General";
  categoryModel.image="images/general.jpg";
  category.add(categoryModel);
  categoryModel = Categorymodel();

  categoryModel.categoryName="Health";
  categoryModel.image="images/health.jpg";
  category.add(categoryModel);
  categoryModel = Categorymodel();

  categoryModel.categoryName="Science";
  categoryModel.image="images/science.jpg";
  category.add(categoryModel);
  categoryModel = Categorymodel();

  categoryModel.categoryName="Sports";
  categoryModel.image="images/sports.jpg";
  category.add(categoryModel);
  categoryModel = Categorymodel();

  return category;
  }