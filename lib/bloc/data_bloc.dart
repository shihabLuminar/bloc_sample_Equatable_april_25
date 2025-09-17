import 'dart:convert';
import 'dart:io';

import 'package:bloc_sample_2/product_model.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

part 'data_event.dart';
part 'data_state.dart';

class DataBloc extends Bloc<DataEvent, DataState> {
  DataBloc() : super(DataInitialState()) {
    on<FetchData>((event, emit) async {
      emit(DataLoadingState());
      // https://fakestoreapi.com/products/1

      final url = Uri.parse("https://fakestoreapi.com/products/1");
      final response = await http.get(url);
      if (response.statusCode == 200) {
        // final convertedData = jsonDecode(response.body);
        final resModel = productFromJson(response.body);
        emit(DataLoadedState(resModel));
      } else {
        // error
        emit(DataErrorState("Failed to fetch data"));
      }
    });
  }
}
