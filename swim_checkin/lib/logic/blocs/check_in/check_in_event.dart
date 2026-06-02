import 'package:equatable/equatable.dart';
import '../../../../data/models/ticket_enums.dart';

abstract class CheckInEvent extends Equatable {
  const CheckInEvent();
  @override
  List<Object?> get props => [];
}

class LoginRequested extends CheckInEvent {
  final String pin;
  const LoginRequested(this.pin);
  @override
  List<Object?> get props => [pin];
}

class SkipLoginDemo extends CheckInEvent {}

class StartScanRequested extends CheckInEvent {}

class UpdateEntryCount extends CheckInEvent {
  final int newCount;
  const UpdateEntryCount(this.newCount);
  @override
  List<Object?> get props => [newCount];
}

class ConfirmCheckInRequested extends CheckInEvent {}

class ResetScanState extends CheckInEvent {}

class SearchQueryChanged extends CheckInEvent {
  final String query;
  const SearchQueryChanged(this.query);
  @override
  List<Object?> get props => [query];
}

class FilterChanged extends CheckInEvent {
  final String? category;
  final TicketType? ticketType;
  final DateTime? date;
  
  const FilterChanged({this.category, this.ticketType, this.date});
  
  @override
  List<Object?> get props => [category, ticketType, date];
}

class ClearFilters extends CheckInEvent {}