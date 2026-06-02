import 'package:equatable/equatable.dart';
import '../../../../data/models/pool_card_model.dart';
import '../../../../data/models/check_in_model.dart';
import '../../../../data/models/ticket_enums.dart';

enum ScanStatus { idle, scanning, result, error }

class CheckInState extends Equatable {
  final bool isAuthenticated;
  final ScanStatus scanStatus;
  final PoolCardModel? currentScannedCard;
  final int entryCount;
  final List<CheckInModel> recentCheckIns;
  final String? errorMessage;
  final String searchQuery;
  final String? filterCategory;
  final TicketType? filterTicketType;
  final DateTime? filterDate;

  const CheckInState({
    this.isAuthenticated = false,
    this.scanStatus = ScanStatus.idle,
    this.currentScannedCard,
    this.entryCount = 1,
    this.recentCheckIns = const [],
    this.errorMessage,
    this.searchQuery = '',
    this.filterCategory,
    this.filterTicketType,
    this.filterDate,
  });

  List<CheckInModel> get filteredRecentCheckIns {
    return recentCheckIns.where((item) {
      bool matchesSearch = true;
      if (searchQuery.isNotEmpty) {
        final query = searchQuery.toLowerCase();
        matchesSearch = item.name.toLowerCase().contains(query) || item.id.toLowerCase().contains(query);
      }
      
      bool matchesCategory = true;
      if (filterCategory != null) {
        matchesCategory = item.category == filterCategory;
      }
      
      bool matchesTicketType = true;
      if (filterTicketType != null) {
        matchesTicketType = item.ticketType == filterTicketType;
      }
      
      bool matchesDate = true;
      if (filterDate != null) {
        matchesDate = item.time.year == filterDate!.year &&
                      item.time.month == filterDate!.month &&
                      item.time.day == filterDate!.day;
      }
      
      return matchesSearch && matchesCategory && matchesTicketType && matchesDate;
    }).toList();
  }

  CheckInState copyWith({
    bool? isAuthenticated,
    ScanStatus? scanStatus,
    PoolCardModel? currentScannedCard,
    int? entryCount,
    List<CheckInModel>? recentCheckIns,
    String? errorMessage,
    String? searchQuery,
    String? filterCategory,
    TicketType? filterTicketType,
    DateTime? filterDate,
  }) {
    return CheckInState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      scanStatus: scanStatus ?? this.scanStatus,
      currentScannedCard: currentScannedCard ?? this.currentScannedCard,
      entryCount: entryCount ?? this.entryCount,
      recentCheckIns: recentCheckIns ?? this.recentCheckIns,
      errorMessage: errorMessage ?? this.errorMessage,
      searchQuery: searchQuery ?? this.searchQuery,
      filterCategory: filterCategory ?? this.filterCategory,
      filterTicketType: filterTicketType ?? this.filterTicketType,
      filterDate: filterDate ?? this.filterDate,
    );
  }

  @override
  List<Object?> get props => [
    isAuthenticated, scanStatus, currentScannedCard, entryCount, 
    recentCheckIns, errorMessage, searchQuery, filterCategory, 
    filterTicketType, filterDate
  ];
}