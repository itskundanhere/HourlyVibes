import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import'package:flutter/material.dart';
import 'package:news_app/model/article_model.dart';
import 'package:news_app/model/categorymodel.dart';
import 'package:news_app/model/slider_model.dart';
import 'package:news_app/pages/article_view.dart';
import 'package:news_app/services/data.dart';
import 'package:news_app/services/news.dart';
import 'package:news_app/services/slider_data.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'dart:ui';


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  List<Categorymodel> categories= [];
  List<SliderModel> slider = [];
  List<ArticleModel> articles = [];
  bool _loading= true;

  int activeIndex=0;
  @override
  void initState() {
    categories= getcategories();
    slider = getslider();
    getNews();
    super.initState();
  }

  getNews()async{
    News newsclass= News();
    await newsclass.getNews();
    print(newsclass.news);
    articles= newsclass.news;
    setState(() {
    _loading= false;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar( 
        title:const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Hourely", style: TextStyle(
              fontWeight: FontWeight.bold),),
            Text("Vibes",
             style: TextStyle(
              fontWeight: FontWeight.bold, color: Colors.blue),
              ),
          ],
        ),

        centerTitle: true,
        elevation: 0.0,
      ),
      body: _loading? 
      const Center(child: CircularProgressIndicator())
      :SingleChildScrollView(
        child: Container(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            Container(
              margin: EdgeInsets.only(left: 12.0),
              height: 70,
              child: ListView.builder(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
            itemCount: categories.length, 
            itemBuilder:  (context, index){
              return CategoryTile(
                image: categories[index].image,
                categoryName: categories[index].categoryName,
              );
            }
            ),
            ),
        
           const SizedBox(
              height: 30.5,
              ),
              Padding(padding: EdgeInsets.only(left: 20.0, right: 15.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
              Text("Breaking News!", style: TextStyle(color: Colors.red, fontSize: 20, fontWeight: FontWeight.bold),),
              Text("View All!", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.w500, fontSize: 16.0),),
              ],
              ),
              ),
        
              const SizedBox(
                height: 20.0,
              ),
        
            CarouselSlider.builder(itemCount: slider.length , itemBuilder: (context, index, realIndex){
              String? res= slider[index].image;
              String? res1= slider[index].name;
              return buildImage(res!, index, res1!);
            }, 
            options: CarouselOptions(
            height: 250,
            autoPlay: true,  
            enlargeCenterPage: true, 
            enlargeStrategy: CenterPageEnlargeStrategy.height,
            onPageChanged:(index, reason) {
              setState(() {
                activeIndex= index; 
              });
            }),
            ),
            const SizedBox(height: 15.0,),
            Center(child: buildIndicator()),
             const SizedBox(
              height: 20.5,
              ),
              Padding(padding: EdgeInsets.only(left: 20.0, right: 15.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
              Text("Trending News!", style: TextStyle(color: Colors.red, fontSize: 20, fontWeight: FontWeight.bold),),
              Text("View All!", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.w500, fontSize: 16.0),),
              ],
              ),
              ),
              const SizedBox(
              height: 10.0 ,
              ),
              Container(
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: ClampingScrollPhysics(),
                  itemCount: articles.length,
                  itemBuilder:  (context,index ){
                  return BlogTile(
                    url: articles[index].url!,
                    desc: articles[index].description!, 
                    imageUrl: articles[index].urlToImage!,
                    title:articles[index].title! , 
                    
                    );
                }
                ),
              ),
          ],
          ),
        ),
      ),
    );
  }


  Widget buildImage(String image, int index, String name)=>Container(
    margin: EdgeInsets.symmetric(horizontal: 5.0),
    child: Stack(
      children: [ 
        ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.asset(
          image, 
          height:250,
          fit:  BoxFit.cover, 
          width: MediaQuery.of(context).size.width,
          ),
      ),
      Container(
        height: 250, 
        padding: EdgeInsets.only(left: 10.0),
        margin: EdgeInsets.only(top: 170.0),
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(color: Colors.black45, borderRadius: BorderRadius.only(bottomLeft: Radius.circular(10), bottomRight: Radius.circular(10),)),
        child:Center(
          child: Text(name, style: TextStyle(color: Colors.white, fontSize: 25.0, fontWeight: FontWeight.bold ),
          ),
        ),
      ),
      ],
    ),
  );


  Widget buildIndicator() => AnimatedSmoothIndicator(
    activeIndex: activeIndex,
    count: slider.length, 
    effect: SlideEffect(
      dotWidth: 15, dotHeight: 15, activeDotColor: Colors.blue
    ),
  );
}




class CategoryTile extends StatelessWidget {
  final image, categoryName;
  CategoryTile ({this.categoryName, this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 16),
      child: Stack(
        children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset(
            image, 
          height: 70, fit: BoxFit.cover,
          width: 120),
        ),
        Container(
          width: 120,
          height: 70,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(6), color: Colors.black38, ),
          
          child: Center(child: Text(categoryName, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
          )),
        )
      ],
      ),
    );
  }
}


class BlogTile extends StatelessWidget {
  String imageUrl, title, desc, url;
  BlogTile({required this.desc, required this. imageUrl, required this.title, required this.url});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> ArticleView(blogUrl: url)));
                },
              
              child: Container(
                margin: EdgeInsets.only(bottom:10.0),
                child: Padding(
                  padding:const EdgeInsets.symmetric(horizontal: 10.0),
                child: Material(
                  elevation: 3.0 ,
                  borderRadius: BorderRadius.circular(15),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical:10.0, horizontal: 3.92),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [ 
                    Container(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: CachedNetworkImage (
                          imageUrl: imageUrl, 
                          height: 150, width: 150,
                           fit: BoxFit.cover, 
                           ),
                        ),
                      ),
                      const SizedBox(width: 8.0,),
                      Column(
                        children: [
                          Container(
                            width: MediaQuery.of(context).size.width/1.9,
                            child: Text(
                              title,
                              maxLines: 2,
                              style: const TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                                fontSize: 18.0,
                              ),
                            ),
                          ),
                          const SizedBox(width: 5.0,),
                           Container(
                            width: MediaQuery.of(context).size.width/1.9,
                            child: Text(
                              desc,
                              maxLines: 5,
                              style: const TextStyle(
                                color: Colors.black54,
                                fontWeight: FontWeight.w500,
                                fontSize: 13.0,
                              ),
                            ),
                          ),
                        ],
                      )
                    ],),
                  ),
                )
                ),
              ),
              );
  }
}