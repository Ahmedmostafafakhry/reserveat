import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad2/components/components.dart';
import 'package:grad2/layout/Customer_layout/cubit/reserveat_cubit.dart';
import 'package:grad2/layout/Customer_layout/cubit/reserveat_state.dart';
import 'package:grad2/models/reservation_app/admin_user_model.dart';
import 'package:grad2/models/reservation_app/categories_user_model.dart';
import 'package:grad2/models/reservation_app/favorit_user_model.dart';
import 'package:grad2/models/reservation_app/occasions_user_model.dart';
import 'package:grad2/moduls/customer/resturants_detailes/resturant_detailes_screen.dart';
import 'package:transparent_image/transparent_image.dart';

import '../category_page/category_screen.dart';

class HomeScreen extends StatelessWidget {
  final urlImages = [
    'https://img.freepik.com/free-photo/happy-waiter-serving-food-group-cheerful-friends-pub_637285-12525.jpg?w=900&t=st=1714076815~exp=1714077415~hmac=91ab063d15a4d8138b3dee8129d2b705e45d27325f7de0351e21e7f175198261',
    'https://img.freepik.com/free-photo/happy-waiter-holding-plates-with-food-looking-camera-while-serving-guests-restaurant_637285-1707.jpg?w=900&t=st=1714077415~exp=1714078015~hmac=402d6779417f0139c9abdbc5751f8228913d227d6c16d2a956bcfacb27cd08d5',
    'https://img.freepik.com/free-photo/new-york-view-with-empire-state-building_23-2150806146.jpg?t=st=1714077473~exp=1714081073~hmac=b572c3d0a5e8610d3f2bc4d37c58beb7fdb208d7cd4e5433399a38af0ca33145&w=740',
  ];

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ReserveCubit, ReserveStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var model = ReserveCubit.get(context).category;
        var admin = ReserveCubit.get(context).admin;
        var Occasions = ReserveCubit.get(context).Occasions;

        return ConditionalBuilder(
          condition: ReserveCubit.get(context).admin.length > 0 &&
              ReserveCubit.get(context).Occasions.length > 0 &&
              ReserveCubit.get(context).category.length > 0,
          builder: (context) {
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 10, right: 10),
                    child: CupertinoSearchTextField(
                      placeholder: 'Search resturants,Categories,bars',
                    ),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  CarouselSlider.builder(
                      itemCount: urlImages.length,
                      itemBuilder: (context, index, realIndex) {
                        final urlImage = urlImages[index];
                        return buildImage(urlImage, index);
                      },
                      options: CarouselOptions(
                          height: 200,
                          initialPage: 0,
                          viewportFraction: 1.0,
                          enableInfiniteScroll: true,
                          reverse: false,
                          autoPlay: true,
                          autoPlayInterval: Duration(seconds: 3),
                          autoPlayAnimationDuration: Duration(seconds: 1),
                          autoPlayCurve: Curves.fastOutSlowIn,
                          scrollDirection: Axis.horizontal)),
                  SizedBox(
                    height: 10.0,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Categories",
                          style: TextStyle(
                              fontSize: 24.0,
                              fontWeight: FontWeight.w800,
                              color: Colors.white),
                        ),
                        SizedBox(
                          height: 10.0,
                        ),
                        Container(
                          height: 100.0,
                          child: ListView.separated(
                              physics: BouncingScrollPhysics(),
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) =>
                                  BuildCategoryItem(
                                      ReserveCubit.get(context).category[index],
                                      context),
                              separatorBuilder: (context, index) => SizedBox(
                                    width: 10.0,
                                  ),
                              itemCount: model.length),
                        ),
                        SizedBox(
                          height: 20.0,
                        ),
                        Text(
                          "Occasions",
                          style: TextStyle(
                              fontSize: 24.0,
                              fontWeight: FontWeight.w800,
                              color: Colors.white),
                        ),
                        SizedBox(
                          height: 10.0,
                        ),
                        Container(
                          height: 100.0,
                          child: ListView.separated(
                              physics: BouncingScrollPhysics(),
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) =>
                                  BuildOccasionsItem(ReserveCubit.get(context)
                                      .Occasions[index]),
                              separatorBuilder: (context, index) => SizedBox(
                                    width: 20.0,
                                  ),
                              itemCount: Occasions.length),
                        ),
                        SizedBox(
                          height: 20.0,
                        ),
                        Text(
                          "Explore",
                          style: TextStyle(
                              fontSize: 24.0,
                              fontWeight: FontWeight.w800,
                              color: Colors.white),
                        ),
                        SizedBox(
                          height: 20.0,
                        ),
                        Container(
                          child: ListView(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            children: List.generate(
                                admin.length,
                                (index) => BuildGridProduct(
                                      admin[index],
                                      context,
                                      index,
                                    )),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            );
          },
          fallback: (context) => Center(child: CircularProgressIndicator()),
        );
      },
    );
  }
}

Widget buildImage(String urlImage, int index) => Container(
      child: Image(
        image: NetworkImage(urlImage),
        width: double.infinity,
        fit: BoxFit.cover,
      ),
    );

Widget BuildCategoryItem(CategoriesUserModel model, context) => InkWell(
      onTap: () {
        navigateTo(context, CategoryScreen());
      },
      child: Stack(
        alignment: AlignmentDirectional.bottomCenter,
        children: [
          Image(
            image: NetworkImage(model.image!),
            height: 100.0,
            width: 100.0,
            fit: BoxFit.cover,
          ),
          Container(
              color: Colors.black.withOpacity(.6),
              width: 100.0,
              child: Text(
                model.name!,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.white),
              ))
        ],
      ),
    );

Widget BuildOccasionsItem(
  OccasionsUserModel model,
) =>
    Stack(
      alignment: AlignmentDirectional.bottomCenter,
      children: [
        Image(
          image: NetworkImage(model.image!),
          height: 100.0,
          width: 100.0,
          fit: BoxFit.cover,
        ),
        Container(
            color: Colors.black.withOpacity(.6),
            width: 100.0,
            child: Text(
              model.name!,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: Colors.white),
            ))
      ],
    );

Widget BuildGridProduct(
  AdminUserModel adminUserModel,
  context,
  index,
) =>
    Card(
      margin: const EdgeInsets.all(8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      clipBehavior: Clip.hardEdge,
      elevation: 2,
      child: InkWell(
        onTap: () async {
          await ReserveCubit.get(context)
              .getComment(adminId: adminUserModel.uId);

          navigateTo(
              context, ResturantDetailesScreen(adminUserModel: adminUserModel));
        },
        child: Stack(children: [
          FadeInImage.memoryNetwork(
            placeholder: kTransparentImage,
            image: adminUserModel.cover!,
            fit: BoxFit.cover,
            height: 200,
            width: double.infinity,
          ),
          Padding(
            padding: const EdgeInsets.all(4.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                InkWell(
                  child: Icon(Icons.favorite,
                      color: ReserveCubit.get(context).favColor
                      // Directly access isFavorite property
                      ),
                  onTap: () {
                    ReserveCubit.get(context).favorite(
                        name: adminUserModel.name, cover: adminUserModel.cover);
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          content: Text("successfully added"),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
          Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                color: Colors.black54,
                padding: EdgeInsets.symmetric(
                  horizontal: 5,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      adminUserModel.name!,
                      maxLines: 12,
                      textAlign: TextAlign.start,
                      overflow: TextOverflow.ellipsis,
                      softWrap: true,
                      style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                    const SizedBox(
                      height: 2.0,
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          color: Colors.yellow,
                        ),
                        Icon(Icons.star, color: Colors.yellow),
                        Icon(Icons.star, color: Colors.yellow),
                        Icon(Icons.star, color: Colors.yellow),
                        Icon(Icons.star, color: Colors.yellow),
                      ],
                    ),
                    SizedBox(
                      height: 5.0,
                    ),
                  ],
                ),
              ))
        ]),
      ),
    );
