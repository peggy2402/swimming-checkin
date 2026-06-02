import 'package:equatable/equatable.dart';
import 'ticket_enums.dart';

class CheckInModel extends Equatable {
  final String id;
  final String name;
  final TicketType ticketType;
  final String category;
  final DateTime time;
  final bool isSuccess;

  const CheckInModel({
    required this.id,
    required this.name,
    required this.ticketType,
    required this.category,
    required this.time,
    required this.isSuccess,
  });

  @override
  List<Object?> get props => [id, name, ticketType, category, time, isSuccess];
}