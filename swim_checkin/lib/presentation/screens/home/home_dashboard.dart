import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../../logic/blocs/check_in/check_in_bloc.dart';
import '../../../../logic/blocs/check_in/check_in_event.dart';
import '../../../../logic/blocs/check_in/check_in_state.dart';
import '../scan/scanner_result_sheet.dart';
import '../../widgets/stat_card.dart';
import '../../widgets/history_tile.dart';
import '../../widgets/filter_bottom_sheet.dart';

class HomeDashboard extends StatelessWidget {
  const HomeDashboard({super.key});

  void _showScannerBottomSheet(BuildContext context) {
    context.read<CheckInBloc>().add(StartScanRequested());
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => const ScannerResultSheet(),
    ).whenComplete(() {
      context.read<CheckInBloc>().add(ResetScanState());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ca trực Sáng',
              style: TextStyle(color: Colors.blueGrey[900], fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              '${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year} - ${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}',
              style: TextStyle(color: Colors.grey[600], fontSize: 14),
            ),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(LucideIcons.userCircle, color: Colors.blueAccent), onPressed: () {})
        ],
      ),
      body: BlocBuilder<CheckInBloc, CheckInState>(
        builder: (context, state) {
          final totalEntries = state.recentCheckIns.where((e) => e.isSuccess).length;
          final currentPeople = totalEntries; // Giả lập dữ liệu
          
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: StatCard(
                        title: 'Số người trong hồ bơi',
                        value: currentPeople.toString(),
                        icon: LucideIcons.users,
                        color: Colors.blueAccent,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: StatCard(
                        title: 'Số lần Check-in hôm nay',
                        value: totalEntries.toString(),
                        icon: LucideIcons.ticket,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Danh sách Check-in gần đây',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueGrey[900]),
                    ),
                    if (state.filterCategory != null || state.filterTicketType != null || state.filterDate != null)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text('Đang lọc', style: TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold)),
                      )
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Tìm theo mã, tên...',
                          prefixIcon: const Icon(LucideIcons.search, size: 20, color: Colors.grey),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                        ),
                        onChanged: (value) => context.read<CheckInBloc>().add(SearchQueryChanged(value)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          )
                        ],
                      ),
                      child: IconButton(
                        icon: const Icon(LucideIcons.slidersHorizontal, color: Colors.blueAccent),
                        onPressed: () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            builder: (ctx) => FilterBottomSheet(
                              currentCategory: state.filterCategory,
                              currentTicketType: state.filterTicketType,
                              currentDate: state.filterDate,
                              onApply: (cat, type, date) {
                                context.read<CheckInBloc>().add(FilterChanged(category: cat, ticketType: type, date: date));
                              },
                              onClear: () {
                                context.read<CheckInBloc>().add(ClearFilters());
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: state.filteredRecentCheckIns.isEmpty 
                    ? const Center(child: Text('Không tìm thấy kết quả phù hợp', style: TextStyle(color: Colors.grey)))
                    : ListView.builder(
                        itemCount: state.filteredRecentCheckIns.length,
                        itemBuilder: (context, index) {
                          final item = state.filteredRecentCheckIns[index];
                          return HistoryTile(item: item);
                        },
                      ),
                )
              ],
            ),
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Container(
        height: 70,
        width: 70,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            colors: [Colors.blueAccent, Colors.lightBlue],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.blueAccent.withOpacity(0.4),
              blurRadius: 15,
              offset: const Offset(0, 5),
            )
          ],
        ),
        child: FloatingActionButton(
          onPressed: () => _showScannerBottomSheet(context),
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: const Icon(LucideIcons.qrCode, size: 32, color: Colors.white),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(icon: const Icon(LucideIcons.home, color: Colors.blueAccent), onPressed: () {}),
            const SizedBox(width: 48), // Chừa không gian cho nút FAB ở giữa
            IconButton(icon: const Icon(LucideIcons.history, color: Colors.grey), onPressed: () {}),
          ],
        ),
      ),
    );
  }
}