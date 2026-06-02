import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../data/models/pool_card_model.dart';
import '../../../../data/models/check_in_model.dart';
import '../../../../data/models/ticket_enums.dart';
import 'check_in_event.dart';
import 'check_in_state.dart';

class CheckInBloc extends Bloc<CheckInEvent, CheckInState> {
  CheckInBloc() : super(const CheckInState()) {
    on<LoginRequested>(_onLoginRequested);
    on<SkipLoginDemo>(_onSkipLoginDemo);
    on<StartScanRequested>(_onStartScanRequested);
    on<UpdateEntryCount>(_onUpdateEntryCount);
    on<ConfirmCheckInRequested>(_onConfirmCheckInRequested);
    on<ResetScanState>(_onResetScanState);
    on<SearchQueryChanged>(_onSearchQueryChanged);
    on<FilterChanged>(_onFilterChanged);
    on<ClearFilters>(_onClearFilters);
  }

  void _onLoginRequested(LoginRequested event, Emitter<CheckInState> emit) {
    if (event.pin == '123456') { // Mock PIN
      emit(state.copyWith(isAuthenticated: true));
    } else {
      emit(state.copyWith(errorMessage: 'Mã PIN không chính xác! Vui lòng thử lại.'));
      emit(state.copyWith(errorMessage: null));
    }
  }

  void _onSkipLoginDemo(SkipLoginDemo event, Emitter<CheckInState> emit) {
    emit(state.copyWith(isAuthenticated: true));
  }

  Future<void> _onStartScanRequested(StartScanRequested event, Emitter<CheckInState> emit) async {
    emit(state.copyWith(scanStatus: ScanStatus.scanning, entryCount: 1));
    await Future.delayed(const Duration(milliseconds: 1500));
    
    // Mock Random Card Result (thay đổi kết quả ngẫu nhiên dựa vào thời gian)
    final now = DateTime.now();
    final isInvalid = now.second % 3 == 0; 
    final isMultiPass = now.second % 2 == 0 && !isInvalid;
    
    final categories = ['Người lớn', 'Trẻ em', 'Học viên'];
    final randomCategory = categories[now.millisecondsSinceEpoch % 3];

    final mockCard = PoolCardModel(
      id: 'PC${now.millisecondsSinceEpoch.toString().substring(8)}',
      name: isInvalid ? 'Nguyễn Văn B (Hết hạn)' : 'Nguyễn Văn A',
      category: randomCategory,
      type: isMultiPass ? TicketType.multiPass : TicketType.monthly,
      status: isInvalid ? TicketStatus.invalid : TicketStatus.valid,
      remainingPasses: isMultiPass ? 5 : 0,
      expiryDate: isInvalid ? '2023-10-01' : '2024-12-31',
      avatarUrl: 'https://i.pravatar.cc/150?u=${now.millisecondsSinceEpoch}',
    );

    emit(state.copyWith(scanStatus: ScanStatus.result, currentScannedCard: mockCard));
  }

  void _onUpdateEntryCount(UpdateEntryCount event, Emitter<CheckInState> emit) {
    if (state.currentScannedCard != null && state.currentScannedCard!.type == TicketType.multiPass) {
      if (event.newCount > 0 && event.newCount <= state.currentScannedCard!.remainingPasses) {
        emit(state.copyWith(entryCount: event.newCount));
      }
    }
  }

  void _onConfirmCheckInRequested(ConfirmCheckInRequested event, Emitter<CheckInState> emit) {
    if (state.currentScannedCard != null) {
      final newCheckIn = CheckInModel(
        id: state.currentScannedCard!.id,
        name: state.currentScannedCard!.name,
        ticketType: state.currentScannedCard!.type,
        category: state.currentScannedCard!.category,
        time: DateTime.now(),
        isSuccess: state.currentScannedCard!.status == TicketStatus.valid,
      );

      final updatedList = List<CheckInModel>.from(state.recentCheckIns)..insert(0, newCheckIn);

      emit(state.copyWith(
        recentCheckIns: updatedList,
        scanStatus: ScanStatus.idle,
        currentScannedCard: null,
      ));
    }
  }

  void _onResetScanState(ResetScanState event, Emitter<CheckInState> emit) {
    emit(state.copyWith(scanStatus: ScanStatus.idle, currentScannedCard: null, entryCount: 1));
  }

  void _onSearchQueryChanged(SearchQueryChanged event, Emitter<CheckInState> emit) {
    emit(state.copyWith(searchQuery: event.query));
  }

  void _onFilterChanged(FilterChanged event, Emitter<CheckInState> emit) {
    emit(CheckInState(
      isAuthenticated: state.isAuthenticated,
      scanStatus: state.scanStatus,
      currentScannedCard: state.currentScannedCard,
      entryCount: state.entryCount,
      recentCheckIns: state.recentCheckIns,
      errorMessage: state.errorMessage,
      searchQuery: state.searchQuery,
      filterCategory: event.category,
      filterTicketType: event.ticketType,
      filterDate: event.date,
    ));
  }

  void _onClearFilters(ClearFilters event, Emitter<CheckInState> emit) {
    emit(CheckInState(
      isAuthenticated: state.isAuthenticated,
      scanStatus: state.scanStatus,
      currentScannedCard: state.currentScannedCard,
      entryCount: state.entryCount,
      recentCheckIns: state.recentCheckIns,
      errorMessage: state.errorMessage,
      searchQuery: state.searchQuery,
      filterCategory: null,
      filterTicketType: null,
      filterDate: null,
    ));
  }
}