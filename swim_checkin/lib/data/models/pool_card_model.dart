import 'package:equatable/equatable.dart';
import 'ticket_enums.dart';

class PoolCardModel extends Equatable {
  final String id;
  final String name;
  final String category; // Người lớn, Trẻ em, Học viên, Gia đình
  final TicketType type;
  final TicketStatus status;
  final int remainingPasses;
  final String expiryDate;
  final String avatarUrl;

  const PoolCardModel({
    required this.id,
    required this.name,
    required this.category,
    required this.type,
    required this.status,
    this.remainingPasses = 0,
    required this.expiryDate,
    required this.avatarUrl,
  });

  @override
  List<Object?> get props => [id, name, category, type, status, remainingPasses, expiryDate, avatarUrl];
}