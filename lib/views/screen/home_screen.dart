import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mindrops/controllers/home_controller/home_controller.dart';
import 'package:mindrops/views/screen/gif_file.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final HomeController homeController = Get.put(HomeController());
  final ScrollController scrollController = ScrollController();
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 300) {
        homeController.loadMore();
      }
    });

    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("GIFs", style: TextStyle(color: Colors.white)),
      ),
      body: Column(
        children: [
          _searchBar(),
          Expanded(
            child: Obx(() {
              if (homeController.loading.value &&
                  homeController.gifs.isEmpty) {
                return Center(child: CupertinoActivityIndicator());
              }

              return GridView.builder(
                controller: scrollController,
                itemCount: homeController.gifs.length +
                    (homeController.loadingMore.value ? 1 : 0),
                padding: EdgeInsets.all(10),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  if (index >= homeController.gifs.length) {
                    return Center(
                        child: CupertinoActivityIndicator(color: Colors.red));
                  }

                  return GifFile(gif: homeController.gifs[index]);
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _searchBar() {
    return Padding(
      padding: EdgeInsets.all(12),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            Icon(CupertinoIcons.search, color: Colors.grey),
            SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: searchController,
                onChanged: homeController.setQuery,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "Search GIFs...",
                ),
              ),
            ),
            Obx(() => homeController.query.value.isNotEmpty
                ? IconButton(
              onPressed: () {
                searchController.clear();
                homeController.setQuery("");
              },
              icon: Icon(Icons.close, color: Colors.grey),
            )
                : SizedBox.shrink())
          ],
        ),
      ),
    );
  }
}
