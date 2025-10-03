import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad2/layout/Customer_layout/cubit/reserveat_state.dart';
import 'package:transparent_image/transparent_image.dart';

import '../../../components/components.dart';
import '../../../layout/Customer_layout/cubit/reserveat_cubit.dart';
import '../../../models/reservation_app/admin_user_model.dart';
import '../../../models/reservation_app/favorit_user_model.dart';
import '../resturants_detailes/resturant_detailes_screen.dart';

class SaveScreen extends StatelessWidget {
  const SaveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReserveCubit()..getFavoriteData(),
      child: BlocConsumer<ReserveCubit, ReserveStates>(
        builder: (context, state) {
          var favorite = ReserveCubit.get(context).favorites;
          var admin = ReserveCubit.get(context).admin;
          return SingleChildScrollView(
            child: Column(children: [
              Container(
                child: ListView(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  children: List.generate(
                      favorite.length,
                      (index) => BuildGridProduct(
                            favorite[index],
                            context,
                            index,
                          )),
                ),
              )
            ]),
          );
        },
        listener: (context, state) {},
      ),
    );
  }
}

Widget BuildGridProduct(
  FavoriteUserModel favoriteUserModel,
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
          // navigateTo(
          //     context, ResturantDetailesScreen(adminUserModel: adminUserModel));
        },
        child: Stack(children: [
          FadeInImage.memoryNetwork(
            placeholder: kTransparentImage,
            image: favoriteUserModel.cover!,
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
                  child: Icon(
                    Icons.favorite,
                    color: Colors.grey[600],
                  ),
                  onTap: () {
                    // ReserveCubit.get(context).favorite(name: adminUserModel.name, cover: adminUserModel.cover);

                  },
                )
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
                      favoriteUserModel.name!,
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
