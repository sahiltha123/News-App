import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:news_app1/models/article_model.dart';
import 'package:news_app1/models/category_model.dart';
import 'package:news_app1/models/slider_model.dart';
import 'package:news_app1/pages/all_news.dart';
import 'package:news_app1/pages/article_view.dart';
import 'package:news_app1/pages/category_news.dart';
import 'package:news_app1/pages/profile.dart';
import 'package:news_app1/pages/saved_news.dart';
import 'package:news_app1/pages/search.dart';
import 'package:news_app1/services/data.dart';
import 'package:news_app1/services/news.dart';
import 'package:news_app1/services/slider_data.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:news_app1/pages/bottom_navigation_bar.dart';


class Home extends StatefulWidget {
  const Home ({super.key});

  @override
  State<Home> createState() => _State();
}

class _State extends State<Home> {

  List<CategoryModel> categories= [];
  List<sliderModel> sliders= [];
  List<ArticleModel> articles= [];
  bool _loading=true;

  int activeIndex = 0;
  int selectedindex = 0;


  PageController pageController = PageController();

  void onItemTapped(int index){
    setState(() {
      selectedindex = index;
    });
     pageController.jumpToPage(index -1);
  }

  @override
  void initState() {
    categories= getCategories();
    getSlider();
    getNews();
    super.initState();
  }

  getNews()async{
    News newsclass = News();
    await newsclass.getNews();
    articles=newsclass.news;
    setState(() {
  _loading=false;
    });
  }

  getSlider() async{
  Sliders slider = Sliders();
  await slider.getSliders();
  sliders= slider.sliders;
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Flutter"),
          Text("News", style: TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold ),
          )
        ],
      ),
        centerTitle: true,
        elevation: 0.0,
      ),


        body: _loading? Center(child: CircularProgressIndicator()): SingleChildScrollView(
          child: Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: EdgeInsets.only(left: 10.0),
                  height: 70,
                  child: ListView.builder(
                    shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemCount: categories.length,
                      itemBuilder: (context, index){
                  return CategoryTitle(
                      image: categories[index].image,
                      categoryName: categories[index].categoryName,
                  );
                }),
                ),



                SizedBox(
                  height: 30.0,
                ),

                Padding(
                  padding: const EdgeInsets.only(left: 10.0, right: 10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Breaking News!", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18.0),),

                      GestureDetector(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=> AllNews(news: "Breaking")));
                        },
                          child: Text("View All", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 16.0,),)),
                    ],
                  ),
                ),

                SizedBox(
                  height: 20,
                ),

                CarouselSlider.builder(
                    itemCount: 5,
                    itemBuilder: (context, index, realIndex){
                  String? res= sliders[index].urlToImage ?? 'default_image.png';
                  String? res1= sliders[index].title ?? 'Default Name';
                  return buildImage(context ,res, index, res1);
                }, options: CarouselOptions(
                  autoPlay: true,
                    height: 250,
                    enlargeCenterPage: true,
                    enlargeStrategy: CenterPageEnlargeStrategy.height,
                  onPageChanged: (index, reason){
                    setState((){
                      activeIndex= index;
                    });
                  }
                ),
                ),

                SizedBox(
                  height: 30.0,
                ),

                Center(child: buildIndicator()),

                SizedBox(
                  height: 30.0,
                ),

                Padding(
                  padding: const EdgeInsets.only(
                      left: 10.0,
                      right: 10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Trending News!",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 18.0),
                      ),
                      GestureDetector(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=> AllNews(news: "Trending")));
                        },
                        child: Text("View All",
                          style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                          fontSize: 16.0, ),),
                      ),
                    ],
                  ),
                ),

                SizedBox(
                  height: 10.0,
                ),

                Container(
                  child: ListView.builder(
                    physics: ClampingScrollPhysics(),
                    shrinkWrap: true,
                      itemCount: articles.length,
                      itemBuilder: (context, index){
                    return BlogTile(
                      url: articles[index].url!,
                        desc: articles[index].description!,
                        title: articles[index].title!,
                        imageUrl: articles[index].urlToImage!);
                  }),
                ),




              ],
            ),
          ),
        ),

      //
      //
      // bottomNavigationBar: BottomNavigationBar(
      //   items: const <BottomNavigationBarItem>[
      //     BottomNavigationBarItem(
      //         icon: Icon(
      //           Icons.home,
      //         ),
      //         label: 'Home'),
      //     BottomNavigationBarItem(
      //         icon: Icon(
      //           Icons.search,
      //         ),
      //         label: 'Search'),
      //     BottomNavigationBarItem(
      //         icon: Icon(
      //           Icons.save,
      //         ),
      //         label: 'Saved'),
      //     BottomNavigationBarItem(
      //         icon: Icon(
      //           Icons.person,
      //         ),
      //         label: 'Profile'),
      //   ], currentIndex: selectedindex,
      //   selectedItemColor: Colors.green,
      //   unselectedItemColor: Colors.grey,
      //   onTap: onItemTapped,
      // ),
    );
  }


Widget buildImage(BuildContext context, String image, int index, String name) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 5.0),
    child: Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: CachedNetworkImage(
            imageUrl: image,
            height: 250,
            fit: BoxFit.cover,
            width: MediaQuery
                .of(context)
                .size
                .width,
          ),
        ),
        Container(
          height: 250,
          padding: EdgeInsets.only(left: 10.0),
          margin: EdgeInsets.only(top: 170.0),
          width: MediaQuery
              .of(context)
              .size
              .width,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(10),
                  bottomRight: Radius.circular(10)),
              color: Colors.black26
          ),
          child: Center(
            child: Text(
              name,
              maxLines: 2,
              style: TextStyle(
                  color: Colors.white,
                fontSize: 18.0,
                fontWeight: FontWeight.bold),),
          ),),
      ],
    ),
  );
}

  Widget buildIndicator() {
    return  AnimatedSmoothIndicator(
      activeIndex: activeIndex,
      count: 5,
      effect: SlideEffect(
          dotWidth: 15,
          dotHeight: 15,
          dotColor: Colors.blue),

    );
  }
}




class CategoryTitle extends StatelessWidget {
final image , categoryName;
CategoryTitle({this.categoryName, this.image});

@override
Widget build(BuildContext context) {
return GestureDetector(
  onTap: (){
    Navigator.push(context, MaterialPageRoute(builder: (context)=> CategoryNews(name: categoryName.toString())));
  },
  child: Container(
  margin: EdgeInsets.only(right:16),
  child: Stack(children: [
  ClipRRect(
  borderRadius: BorderRadius.circular(6),
  child: Image.asset(
  image,
  width: 120,
  height: 70,
  fit: BoxFit.cover,
  ),
  ),
  Container(
  width: 120,
  height: 70,
  decoration: BoxDecoration(
  borderRadius: BorderRadius.circular(6),
  color: Colors.black38),
  child: Center(
  child: Text(
  categoryName, style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),)),
  )
  ],),
  ),
);
}
}

class BlogTile extends StatelessWidget {
  String imageUrl, title, desc, url;
  BlogTile({required this.desc, required this.imageUrl, required this.title, required this.url});

  @override
  Widget build(BuildContext context) {
    return
      GestureDetector(
        onTap: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=> ArticleView(blogUrl: url)));
        },
        child: Container(
          margin: EdgeInsets.only(bottom: 10.0,),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Material(
              elevation: 3.0,
              borderRadius: BorderRadius.circular(10),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 5.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: CachedNetworkImage(
                            imageUrl: imageUrl,
                            height: 120,
                            width: 120,
                            fit: BoxFit.cover,
                          )),
                    ),

                    SizedBox(width: 8.0,),

                    Column(
                      children: [
                        Container(
                            width: MediaQuery.of(context).size.width/1.8,
                            child: Text(
                              title,
                              maxLines: 2,
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                                fontSize: 17.0, ),)),

                        SizedBox(height: 7.0,),

                        Container(
                            width: MediaQuery.of(context).size.width/1.8,
                            child: Text(
                              desc,
                              maxLines: 3,
                              style: TextStyle(
                                color: Colors.black54,
                                fontWeight: FontWeight.w500,
                                fontSize: 17.0, ),
                            ),

                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

        ),
      );

  }
}

