import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../data/models/check_in_model.dart';
import '../../../data/models/ticket_enums.dart';

class HistoryDetailSheet extends StatelessWidget {
  final CheckInModel item;
  const HistoryDetailSheet({super.key, required this.item});

  String _getTicketTypeName(TicketType type) {
    switch (type) {
      case TicketType.monthly: return 'Vé Tháng';
      case TicketType.daily: return 'Vé Ngày';
      case TicketType.multiPass: return 'Vé Lượt';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),
          Icon(
            item.isSuccess ? LucideIcons.checkCircle2 : LucideIcons.xCircle,
            color: item.isSuccess ? Colors.green : Colors.red,
            size: 64,
          ),
          const SizedBox(height: 16),
          Text(
            item.isSuccess ? 'Check-in Hợp lệ' : 'Check-in Không hợp lệ',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: item.isSuccess ? Colors.green : Colors.red,
            ),
          ),
          const SizedBox(height: 32),
          _buildDetailRow('Mã thẻ / ID:', item.id),
          _buildDetailRow('Họ và tên:', item.name),
          _buildDetailRow('Loại vé:', _getTicketTypeName(item.ticketType)),
          _buildDetailRow('Phân loại:', item.category),
          _buildDetailRow(
            'Thời gian quét:',
            '${item.time.hour}:${item.time.minute.toString().padLeft(2, '0')} - ${item.time.day.toString().padLeft(2, '0')}/${item.time.month.toString().padLeft(2, '0')}/${item.time.year}',
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () => Navigator.pop(context),
              child: const Text('Đóng', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 16), // Padding bottom for safe area
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 16)),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(color: Colors.blueGrey[900], fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}