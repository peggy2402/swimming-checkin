import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../logic/blocs/check_in/check_in_bloc.dart';
import '../../../logic/blocs/check_in/check_in_event.dart';
import '../../../logic/blocs/check_in/check_in_state.dart';
import '../../../data/models/ticket_enums.dart';

class ScannerResultSheet extends StatelessWidget {
  const ScannerResultSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.75,
      decoration: const BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: BlocBuilder<CheckInBloc, CheckInState>(
        builder: (context, state) {
          if (state.scanStatus == ScanStatus.scanning) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(LucideIcons.scanLine, color: Colors.blueAccent, size: 64),
                  SizedBox(height: 16),
                  Text('Đang quét mã QR...', style: TextStyle(color: Colors.white, fontSize: 18)),
                  SizedBox(height: 16),
                  CircularProgressIndicator(color: Colors.blueAccent),
                ],
              ),
            );
          }

          if (state.scanStatus == ScanStatus.result && state.currentScannedCard != null) {
            final card = state.currentScannedCard!;
            final isInvalid = card.status == TicketStatus.invalid;
            final isMultiPass = card.type == TicketType.multiPass;

            return Center(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        CircleAvatar(
                          radius: 40,
                          backgroundImage: NetworkImage(card.avatarUrl),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: isInvalid ? Colors.red : Colors.green,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: Icon(
                            isInvalid ? LucideIcons.x : LucideIcons.check,
                            color: Colors.white,
                            size: 20,
                          ),
                        )
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(card.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    Text(card.id, style: TextStyle(color: Colors.grey[600])),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.purple.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${card.category} - ${card.type == TicketType.multiPass ? 'Vé Lượt' : (card.type == TicketType.monthly ? 'Vé Tháng' : 'Vé Ngày')}',
                        style: const TextStyle(color: Colors.purple, fontWeight: FontWeight.w600),
                      ),
                    ),
                    const SizedBox(height: 24),

                    if (isInvalid) ...[
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Row(
                          children: [
                            Icon(LucideIcons.alertTriangle, color: Colors.red),
                            SizedBox(width: 8),
                            Expanded(child: Text('Vé không hợp lệ / Đã hết hạn', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold))),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
                          child: const Text('Đóng'),
                        ),
                      )
                    ] else ...[
                      if (isMultiPass) ...[
                        Text('Số lượt còn lại: ${card.remainingPasses}', style: const TextStyle(fontSize: 16)),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              onPressed: () => context.read<CheckInBloc>().add(UpdateEntryCount(state.entryCount - 1)),
                              icon: const Icon(LucideIcons.minusCircle),
                              color: Colors.blueAccent,
                              iconSize: 32,
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.blueAccent),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text('${state.entryCount}', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                            ),
                            IconButton(
                              onPressed: () => context.read<CheckInBloc>().add(UpdateEntryCount(state.entryCount + 1)),
                              icon: const Icon(LucideIcons.plusCircle),
                              color: Colors.blueAccent,
                              iconSize: 32,
                            ),
                          ],
                        ),
                      ] else ...[
                        Text('Hạn sử dụng: ${card.expiryDate}', style: const TextStyle(fontSize: 16)),
                      ],
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          onPressed: () {
                            context.read<CheckInBloc>().add(ConfirmCheckInRequested());
                            Navigator.pop(context);
                          },
                          child: Text(
                            isMultiPass ? 'Xác nhận (Trừ ${state.entryCount} lượt)' : 'Xác nhận Check-in',
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                      )
                    ],
                  ],
                ),
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}