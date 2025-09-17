import 'dart:developer';

import 'package:bloc_sample_2/bloc/data_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MyApp Home')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<DataBloc>().add(FetchData());
        },
      ),
      body: BlocConsumer<DataBloc, DataState>(
        builder: (context, state) {
          if (state is DataLoadingState) {
            return Center(child: CircularProgressIndicator());
          }

          if (state is DataLoadedState) {
            return Column(
              children: [
                Text(state.product.title.toString()),
                Text(state.product.price.toString()),
              ],
            );
          }

          if (state is DataInitialState || state is DataErrorState) {
            return Center(child: Text("no data found"));
          }

          return Container();
        },
        listener: (context, state) {
          if (state is DataErrorState) {
            log("error state");
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
      ),
    );
  }
}

class Student extends Equatable {
  final String name;
  const Student(this.name);

  @override
  List<Object?> get props => [name];
}
