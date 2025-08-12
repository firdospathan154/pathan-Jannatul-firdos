import 'package:flutter/material.dart';
import 'package:team_4/model/model_staff.dart';

class RepoStaff{
  static List<ModelStaff>getStaff(){
    return[
      ModelStaff(iconData:Icons.dashboard, tooltip:"dashboard"),
      ModelStaff(iconData:Icons.person, tooltip:"staff"),
      ModelStaff(iconData:Icons.list_alt, tooltip:"Bill"),
      ModelStaff(iconData:Icons.logout, tooltip:"Logout"),
    ];
  }

}