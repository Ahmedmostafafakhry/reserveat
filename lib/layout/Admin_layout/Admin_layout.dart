import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad2/layout/Admin_layout/cubit/admin_cubit.dart';
import 'package:grad2/layout/Admin_layout/cubit/admin_state.dart';
import 'package:grad2/shared/styles/colors.dart';

import 'package:grad2/shared/styles/icon_broken.dart';

class AdminAppLayout extends StatelessWidget {
  const AdminAppLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AdminCubit()
        ..getAdminData()
        ..getComments(),
      child: BlocConsumer<AdminCubit, AdminStates>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = AdminCubit.get(context);
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              iconTheme: IconThemeData(color: Colors.black),
              systemOverlayStyle: SystemUiOverlayStyle.dark,
              backgroundColor: Colors.white,
              title: Text(
                cubit.titles[cubit.currentIndex],
                style: TextStyle(color: ColorConstant.blackColor),
              ),
              actions: [
                IconButton(onPressed: () {}, icon: Icon(IconBroken.Profile))
              ],
            ),
            body: cubit.screen[cubit.currentIndex],
            bottomNavigationBar: BottomNavigationBar(
                selectedItemColor: Colors.blue,
                backgroundColor: Colors.white,
                currentIndex: cubit.currentIndex,
                onTap: (index) {
                  cubit.changeBottomNav(index);
                },
                items: const [
                  BottomNavigationBarItem(
                      icon: Icon(
                        IconBroken.Home,
                      ),
                      label: "Home"),

                  BottomNavigationBarItem(
                      icon: Icon(IconBroken.Setting), label: "Settings")
                ]),
          );
        },
      ),
    );
  }
}
