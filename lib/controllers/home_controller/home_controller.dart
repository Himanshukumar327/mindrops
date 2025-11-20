import 'package:mindrops/controllers/services/home_api.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final RxList gifs = [].obs;

  RxBool loading = false.obs;
  RxBool loadingMore = false.obs;
  RxString query = "".obs;

  String pos = "";
  int limit = 20;

  bool get isSearchMode => query.value.trim().isNotEmpty;

  @override
  void onInit() {
    super.onInit();

    // Debounce search input
    debounce(query, (_) {
      pos = "";
      gifs.clear();
      fetchGifs();
    }, time: const Duration(milliseconds: 500));

    fetchGifs();
  }

  Future<void> fetchGifs() async {
    loading.value = true;

    Map<String, dynamic> res;

    if (isSearchMode) {
      res = await HomeApi.search(query.value.trim(), limit: limit, pos: pos);
    } else {
      res = await HomeApi.trending(limit: limit, pos: pos);
    }

    gifs.addAll(res["results"] ?? []);
    pos = res["next"] ?? "";

    loading.value = false;
  }

  Future<void> loadMore() async {
    if (pos.isEmpty) return;

    loadingMore.value = true;

    Map<String, dynamic> res;

    if (isSearchMode) {
      res = await HomeApi.search(query.value.trim(), limit: limit, pos: pos);
    } else {
      res = await HomeApi.trending(limit: limit, pos: pos);
    }

    gifs.addAll(res["results"] ?? []);
    pos = res["next"] ?? "";

    loadingMore.value = false;
  }

  void setQuery(String v) {
    query.value = v;
  }
}
