import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grad2/layout/Customer_layout/cubit/reserveat_cubit.dart';
import 'package:grad2/layout/Customer_layout/cubit/reserveat_state.dart';
import 'package:grad2/moduls/customer/settings/settings_screen.dart';
import 'package:grad2/shared/styles/icon_broken.dart';

class ReserveAppLayout extends StatelessWidget {
  const ReserveAppLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReserveCubit()
        ..getuserData()
        ..getAdminData()
        ..getOccasions()
        ..getCategories(),
      child: BlocConsumer<ReserveCubit, ReserveStates>(
        listener: (context, state) {
          if (state is SettingsState) {
            Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SettingsScreen(),
                ));
          }
        },
        builder: (context, state) {
          var cubit = ReserveCubit.get(context);
          return Scaffold(
            appBar: AppBar(
              title: Text(
                cubit.titles[cubit.currentIndex],
              ),
              actions: [
                IconButton(onPressed: () {}, icon: Icon(IconBroken.Profile)),
              ],
            ),
            body: cubit.screen[cubit.currentIndex],
            bottomNavigationBar: BottomNavigationBar(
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
                      icon: Icon(Icons.favorite), label: "save"),
                  BottomNavigationBarItem(
                      icon: Icon(IconBroken.Calendar), label: "reservation"),
                  BottomNavigationBarItem(
                      icon: Icon(IconBroken.Setting), label: "Settings")
                ]),
          );
        },
      ),
    );
  }
}
