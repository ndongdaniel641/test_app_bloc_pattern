import 'package:flutter/material.dart';
import 'package:flutter_application_1/accueil.dart';
import 'package:flutter_application_1/features/product/data/datasources/data_product_provider_impl.dart';
import 'package:flutter_application_1/features/product/data/repositories/product_repository_impl.dart';
import 'package:flutter_application_1/features/product/presentation/bloc/product_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(
          create: (context) => ProductRepositoryImpl(DataProviderImpl()),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                ProductBloc(ProductRepositoryImpl(DataProviderImpl())),
          ),
        ],
        child: GetMaterialApp(
          title: 'Flutter Demo',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          ),
          home: Accueil(),
        ),
      ),
    );
  }
}
