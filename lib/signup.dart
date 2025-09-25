import "package:flutter/material.dart";
import "package:get/get.dart";
import 'controller.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final Controller controller = Get.put(Controller());

  @override
  void initState() {
    super.initState();
    controller.fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text("Signup Page"),
            Container(
              height: 400,
              width: double.infinity,
              child: Obx(
                () => Expanded(
                  child: ListView.builder(
                    itemCount: controller.post.length,
                    itemBuilder: (context, index) {
                      final user = controller.post[index];
                      return InkWell(
                        onTap: () {
                          controller.moveToTop(index);
                        },
                        child: Column(
                          children: [
                            Text(user.userId.toString()),
                            ListTile(
                              title: Text(user.title),
                              subtitle: Text(user.body),
                              trailing: Text(user.id.toString()),
                            ),
                            Divider(),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
