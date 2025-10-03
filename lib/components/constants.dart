import 'package:flutter/material.dart';
import 'package:grad2/components/components.dart';
import 'package:grad2/moduls/admin/Admin_reserve_login/reserve.dart';
import 'package:grad2/moduls/customer/Customer_reserve_login/reserve.dart';

import '../shared/network/local/cach_helper.dart';

void SignoutCustomer(BuildContext context){
  CachHelper.removeData(key: 'CuId').then((value) {
              if(value){
                navigateAndFinish(context, ReserveLoginScreen());
              }
            });
}
void SignoutSocial(BuildContext context){
  CachHelper.removeData(key: 'AuId').then((value) {
              if(value){
                navigateAndFinish(context, AdminLoginScreen());
              }
            });
}

// void printFullText(String text){
//   final Pattern=RegExp('.{1,800}');
//   Pattern.allMatches(text).forEach((match)=>print(match.group(0)));
// }
dynamic auId='';
dynamic cuId='';
