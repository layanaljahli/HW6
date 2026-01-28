import 'package:flutter/material.dart';
import 'package:my_hw_6/model/my_model.dart';
import 'package:my_hw_6/service/api.dart';

class DataScreen extends StatelessWidget {
  const DataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: FutureBuilder<List<ProductModel>>(
          future: Api().getProducts(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            return GridView.builder(
              itemCount: snapshot.data?.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.8,
              ),
              itemBuilder: (context, index) {
                return Container(
                  color: Colors.pink.shade300,
                  child: Column(
                    children: [
                      Image.network(snapshot.data![index].thumbnail ?? ""),
                      Text(snapshot.data![index].title ?? ""),
                      Text("\$${snapshot.data![index].price ?? 0}"),
                      Text("${snapshot.data![index].rating ?? 0}"),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
