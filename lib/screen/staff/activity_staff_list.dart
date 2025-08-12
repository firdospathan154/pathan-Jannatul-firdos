import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:team_4/repository/repo_staff.dart';
import 'package:team_4/screen/staff/activity_staff_register.dart';

class ActivityStaffList extends StatelessWidget {
  const ActivityStaffList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        crossAxisAlignment:CrossAxisAlignment.stretch ,
        children: [
          Expanded(
            flex: 2,
            child: Container(
              color: Colors.white,
              child: ListView.builder(
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Icon(RepoStaff.getStaff()[index].iconData),
                    title:Text (RepoStaff.getStaff()[index].tooltip),
                  );
                },
                itemCount: RepoStaff.getStaff().length,
              ),
            ),
          ),
          Expanded(
            flex: 8,
            child: Container(color: Colors.blueGrey, child: Center(
              child: Text("Staff List"),
            )),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
        Get.to(ActivityStaffRegister());
        }

        ,
        child: Icon(Icons.add),
        tooltip: 'Add',
        backgroundColor: Colors.white

        ,
      ),

    );
  }
}
