import 'package:get/get.dart';
import 'package:sampan/model.dart';
import 'service.dart';

class Controller extends GetxController {
  Service service = Service();
  RxBool isLoading = false.obs;
  RxList<PostModel> post = <PostModel>[].obs;

  void fetchData() async {
    // Simulate a network call or any async operation
    await Future.delayed(Duration(seconds: 2));
    print("Data fetched");
    try {
      isLoading(true);
      var data = await service.fetchData('posts');
      if (data != null) {
        print(data);
        post.addAll(data); // Use addAll for a list
      }
    } catch (e) {
      rethrow;
    } finally {
      isLoading(false);
    }
  }

  void moveToTop(int index) {
    if (index < post.length) {
      final item = post.removeAt(index);
      post.insert(0, item);
    }
  }

  
}
