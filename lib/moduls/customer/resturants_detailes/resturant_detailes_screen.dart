import 'dart:io';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad2/components/components.dart';
import 'package:grad2/layout/Customer_layout/cubit/reserveat_cubit.dart';
import 'package:grad2/layout/Customer_layout/cubit/reserveat_state.dart';
import 'package:grad2/models/reservation_app/admin_user_model.dart';
import 'package:grad2/models/reservation_app/comments_model.dart';
import 'package:grad2/moduls/customer/360%20dgree/360%20dgree.dart';
import 'package:grad2/shared/styles/icon_broken.dart';
import 'package:transparent_image/transparent_image.dart';
import 'package:url_launcher/url_launcher.dart';

import '../make_reservation/make_reservation_screen.dart';

class ResturantDetailesScreen extends StatelessWidget {
  final AdminUserModel adminUserModel;

  ResturantDetailesScreen({super.key, required this.adminUserModel});

  // const ResturantDetailesScreen({super.key});

  List names = [
    {'name': 'Resturant'},
    {'name': 'Menu'},
    {'name': 'Reviews'},
    {'name': '360'},
    {'name': 'Detailes'}
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReserveCubit()
        ..getComment(adminId: adminUserModel.uId)
        ..getuserData(),
      child: BlocConsumer<ReserveCubit, ReserveStates>(
        listener: (context, state) {},
        builder: (context, state) {
          return Scaffold(
              body: CustomScrollView(
            slivers: [
              buildSliverAppBar(adminUserModel),
              SliverList(
                  delegate: SliverChildListDelegate([
                Container(
                  margin: EdgeInsets.fromLTRB(14, 14, 14, 0),
                  padding: EdgeInsets.all(8),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      breif(adminUserModel, context),
                      SizedBox(
                        height: 30.0,
                      ),
                      ListView_(names),
                      myDivider(),
                      SizedBox(
                        height: 30.0,
                      ),
                      reserveButton(adminUserModel, context),
                      SizedBox(
                        height: 20.0,
                      ),
                      menuText(context),
                      SizedBox(
                        height: 10.0,
                      ),
                      menu(),
                      SizedBox(
                        height: 30.0,
                      ),
                      writeComment(context, adminUserModel),
                      SizedBox(
                        height: 30.0,
                      ),
                      reviews(context),
                      Container(
                        height: 200,
                        child: ListView.separated(
                          itemBuilder: (context, index) => displayComment(
                              index,
                              context,
                              ReserveCubit.get(context).comments[index]),
                          itemCount: ReserveCubit.get(context).comments.length,
                          separatorBuilder: (context, index) => SizedBox(
                            height: 5.0,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 20.0,
                      ),
                      // ElevatedButton(
                      //     onPressed: () {
                      //       navigateTo(context, Panaroma());
                      //     },
                      //     child: Text("360 dgree")),
                      SizedBox(
                        height: 20.0,
                      ),
                      resturantDetailes(adminUserModel, context)
                    ],
                  ),
                )
              ]))
            ],
          ));
        },
      ),
    );
  }
}

Widget reviews(context) => Text(
      "Reviews",
      style:
          Theme.of(context).textTheme.bodyLarge!.copyWith(color: Colors.white),
    );

Widget writeCommentext(context) => Text(
      "Write Comment",
      style:
          Theme.of(context).textTheme.bodyLarge!.copyWith(color: Colors.white),
    );

Widget displayComment(context, index, CommentsUserModel commentsUserModel) =>
    Card(
      color: Color.fromARGB(255, 20, 24, 40),
      clipBehavior: Clip.antiAliasWithSaveLayer,
      elevation: 5.0,
      margin: EdgeInsets.symmetric(horizontal: 2.0),
      child: Padding(
        padding: EdgeInsets.all(10.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20.0,
                backgroundImage: NetworkImage("${commentsUserModel.image}"),
              ),
              SizedBox(
                width: 15.0,
              ),
              Expanded(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "${commentsUserModel.customerName}",
                          style: TextStyle(
                              height: 1.4,
                              fontSize: 15.0,
                              fontWeight: FontWeight.bold,
                              color: Colors.white),
                        ),
                      ),
                      SizedBox(
                        width: 5.0,
                      ),
                    ],
                  ),
                ],
              )),
              SizedBox(
                width: 15.0,
              ),
              Text("1", style: TextStyle(fontSize: 8, color: Colors.white))
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 15.0),
            child: Container(
              width: double.infinity,
              height: 1.0,
              color: Colors.white,
            ),
          ),
          Text("${commentsUserModel.comments}",
              style: TextStyle(color: Colors.white, fontSize: 15)),
        ]),
      ),
    );

Widget writeComment(context, AdminUserModel adminUserModel) {
  var textController = TextEditingController();
  return Container(
    padding: EdgeInsets.all(8.0),
    decoration: BoxDecoration(
      color: Color.fromARGB(255, 20, 24, 40),
      borderRadius: BorderRadius.circular(12.0),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.5),
          spreadRadius: 2,
          blurRadius: 3,
          offset: Offset(0, 2), // changes position of shadow
        ),
      ],
    ),
    child: Row(
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 20, 24, 40),
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: TextFormField(
              controller: textController,
              decoration: InputDecoration(
                hintText: 'Enter your comment...',
                hintStyle: TextStyle(
                  color: Colors.grey[400],
                  fontStyle: FontStyle.italic,
                ),
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                border: InputBorder.none,
              ),
              maxLines: null,
            ),
          ),
        ),
        SizedBox(width: 16.0),
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              ReserveCubit.get(context).Comment(
                text: textController.text,
                adminId: adminUserModel.uId,
              );
            },
            borderRadius: BorderRadius.circular(8.0),
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Text(
                'Submit',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

Widget menuText(context) => Column(
      children: [
        Text(
          "Menu",
          style: Theme.of(context)
              .textTheme
              .bodyLarge!
              .copyWith(color: Colors.white),
        )
      ],
    );

Widget menu() => Card(
      margin: const EdgeInsets.all(0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      clipBehavior: Clip.hardEdge,
      elevation: 2,
      child: InkWell(
        onTap: () {},
        child: Stack(children: [
          FadeInImage.memoryNetwork(
            placeholder: kTransparentImage,
            image:
                'https://img.freepik.com/free-vector/modern-restaurant-menu-burgers_52683-48983.jpg?t=st=1714953453~exp=1714957053~hmac=7bccf9def814a8961638bc36223ed7df8cfb5b57d82ce226ba434c4bc7168f2b&w=900',
            fit: BoxFit.cover,
            height: 200,
            width: double.infinity,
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
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'See Full Menu',
                      maxLines: 12,
                      textAlign: TextAlign.start,
                      overflow: TextOverflow.ellipsis,
                      softWrap: true,
                      style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                  ],
                ),
              ))
        ]),
      ),
    );

Widget reserveButton(AdminUserModel adminUserModel, context) => Container(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
          style: ButtonStyle(
              shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25))),
              backgroundColor: MaterialStatePropertyAll(
                  const Color.fromARGB(255, 131, 17, 9))),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      MakeReservationScreen(adminUserModel: adminUserModel)),
              (Route<dynamic> route) => false,
            );
          },
          child: Text(
            "Reserve Now!",
            style: TextStyle(
                fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold),
          )),
    );

Widget ListView_(names) => Container(
      height: 30,
      child: ListView.separated(
        separatorBuilder: (context, index) => SizedBox(
          width: 20.0,
        ),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Text(names[index]['name'],
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium!
                  .copyWith(color: Colors.white));
        },
        itemCount: names.length,
      ),
    );

Widget buildSliverAppBar(AdminUserModel adminUserModel) {
  return SliverAppBar(
    expandedHeight: 550,
    pinned: true,
    stretch: true,
    flexibleSpace: FlexibleSpaceBar(
      title: Text(
        textAlign: TextAlign.start,
        adminUserModel.name!,
        style: TextStyle(color: Colors.white),
      ),
      background: Hero(
        tag: adminUserModel.uId!,
        child: CarouselSlider.builder(
            itemBuilder: (context, index, realIndex) =>
                buildImage(adminUserModel, index, context),
            itemCount: adminUserModel.images!.length,
            options: CarouselOptions(
                height: double.infinity,
                initialPage: 0,
                viewportFraction: 1.0,
                enableInfiniteScroll: true,
                reverse: false,
                autoPlay: true,
                autoPlayInterval: Duration(seconds: 3),
                autoPlayAnimationDuration: Duration(seconds: 1),
                autoPlayCurve: Curves.fastOutSlowIn,
                scrollDirection: Axis.horizontal)),
      ),
    ),
  );
}

Widget buildImage(AdminUserModel adminUserModel, index, context) => Stack(
      alignment: AlignmentDirectional.bottomEnd,
      children: [
        Image(
          image: NetworkImage("${adminUserModel.images![index]}"),
          fit: BoxFit.cover,
          height: double.infinity,
          width: double.infinity,
        ),
        Padding(
          padding: EdgeInsets.all(8.0),
        )
      ],
    );

Widget breif(AdminUserModel adminUserModel, context) => Column(
      children: [
        Row(
          children: [
            Icon(
              IconBroken.Ticket,
              size: 25,
              color: Colors.white,
            ),
            SizedBox(
              width: 10.0,
            ),
            Text("Minimum Charge",
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium!
                    .copyWith(color: Colors.white)),
            SizedBox(
              width: 10.0,
            ),
            Text("500",
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium!
                    .copyWith(color: Colors.white)),
          ],
        ),
        SizedBox(
          height: 10.0,
        ),
        Row(
          children: [
            Icon(
              Icons.restaurant,
              size: 25,
              color: Colors.white,
            ),
            SizedBox(
              width: 10.0,
            ),
            Text("Bar",
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium!
                    .copyWith(color: Colors.white)),
            SizedBox(
              width: 5.0,
            ),
            Text("/",
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium!
                    .copyWith(color: Colors.white)),
            SizedBox(
              width: 5.0,
            ),
            Text("Resturants",
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium!
                    .copyWith(color: Colors.white)),
          ],
        ),
      ],
    );

Widget resturantDetailes(AdminUserModel adminUserModel, context) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Detailes",
            style: Theme.of(context)
                .textTheme
                .bodyMedium!
                .copyWith(color: Colors.white)),
        SizedBox(
          height: 15.0,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.phone,
                  size: 25,
                  color: Colors.white,
                ),
                SizedBox(
                  width: 10.0,
                ),
                Text("Phone Number",
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .copyWith(color: Colors.white)),
                SizedBox(
                  width: 10.0,
                ),
                Text("${adminUserModel.phone}",
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .copyWith(color: Colors.red)),
              ],
            ),
            SizedBox(
              height: 10.0,
            ),
            Row(
              children: [
                Icon(
                  Icons.money,
                  size: 25,
                  color: Colors.white,
                ),
                SizedBox(
                  width: 10.0,
                ),
                Text("${adminUserModel.minCharges}",
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .copyWith(color: Colors.white)),
                SizedBox(
                  width: 5.0,
                ),
                Text("Minimum Charge",
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .copyWith(color: Colors.white)),
              ],
            ),
            SizedBox(
              height: 10.0,
            ),
            Row(
              children: [
                Icon(
                  Icons.restaurant,
                  size: 25,
                  color: Colors.white,
                ),
                SizedBox(
                  width: 10.0,
                ),
                Text("${adminUserModel.type}",
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .copyWith(color: Colors.white)),
              ],
            ),
            SizedBox(
              height: 10.0,
            ),
            Row(
              children: [
                Icon(
                  Icons.watch,
                  size: 25,
                  color: Colors.white,
                ),
                SizedBox(
                  width: 10.0,
                ),
                Text("Hours:Open",
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .copyWith(color: Colors.white)),
                SizedBox(
                  width: 5.0,
                ),
                Text("${adminUserModel.hours}",
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .copyWith(color: Colors.white)),
              ],
            ),
            SizedBox(
              height: 10.0,
            ),
            Row(
              children: [
                Icon(
                  Icons.payment,
                  size: 25,
                  color: Colors.white,
                ),
                SizedBox(
                  width: 5.0,
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("paymnt option",
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium!
                          .copyWith(color: Colors.white)),
                ),
                SizedBox(
                  width: 5.0,
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 60.0),
              child: Text("Visa/mastercard",
                  style: Theme.of(context)
                      .textTheme
                      .labelSmall!
                      .copyWith(color: Colors.white)),
            ),
            SizedBox(
              height: 10.0,
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    "${adminUserModel.describtion}",
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .copyWith(color: Colors.white),
                    textAlign: TextAlign.justify,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 30.0,
            ),
            Row(
              children: [
                RichText(
                  text: TextSpan(
                      text: 'Location'.toUpperCase(),
                      style: TextStyle(fontSize: 30, color: Colors.blue),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () async {
                          var url = "${adminUserModel.urllocation}";
                          if (await canLaunch(url)) {
                            await launch(url);
                          } else {
                            throw "cannot";
                          }
                        }),
                )
              ],
            ),
          ],
        ),
      ],
    );
