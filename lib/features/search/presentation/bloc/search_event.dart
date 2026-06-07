import 'package:equatable/equatable.dart';

abstract class SearchEvent extends Equatable {
  const SearchEvent();

  @override
  List<Object?> get props => [];
}

class SearchProductsEvent extends SearchEvent {
  final String query;

  const SearchProductsEvent({required this.query});

  @override
  List<Object?> get props => [query];
}

class ClearSearchEvent extends SearchEvent {
  const ClearSearchEvent();
}

class ApplyFilterEvent extends SearchEvent {
  final String? gender;
  final List<String> brands;
  final double minPrice;
  final double maxPrice;
  final List<String> colors;

  const ApplyFilterEvent({
    this.gender,
    this.brands = const [],
    required this.minPrice,
    required this.maxPrice,
    this.colors = const [],
  });

  @override
  List<Object?> get props => [gender, brands, minPrice, maxPrice, colors];
}