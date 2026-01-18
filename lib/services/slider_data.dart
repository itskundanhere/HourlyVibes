import 'package:news_app/model/slider_model.dart';

List<SliderModel> getslider(){
  List<SliderModel> slider=[];
  SliderModel categoryModel= new SliderModel();

  categoryModel.image="images/business.jpg";
  categoryModel.name="Stock Markets Hit New All-Time High";
  slider.add(categoryModel);
  categoryModel = new SliderModel();

  categoryModel.image="images/entertainment.jpg";
  categoryModel.name="New Blockbuster Movie Breaks Box Office Records";
  slider.add(categoryModel);
  categoryModel = new SliderModel();

  categoryModel.image="images/general.jpg";
  categoryModel.name="Breaking News: Major Political Development";
  slider.add(categoryModel);
  categoryModel = new SliderModel();

  categoryModel.image="images/health.jpg";
  categoryModel.name="New Medical Breakthrough in Cancer Treatment";
  slider.add(categoryModel);
  categoryModel = new SliderModel();

  categoryModel.image="images/science.jpg";
  categoryModel.name="Scientists Discover Revolutionary Space Technology";
  slider.add(categoryModel);
  categoryModel = new SliderModel();

  categoryModel.image="images/sports.jpg";
  categoryModel.name="Championship Team Wins Historic Victory";
  slider.add(categoryModel);
  categoryModel = new SliderModel();

  

  return slider;
  }