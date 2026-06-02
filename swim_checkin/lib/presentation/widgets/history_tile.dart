import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../data/models/check_in_model.dart';
import '../../../data/models/ticket_enums.dart';
import 'history_detail_sheet.dart';

class HistoryTile extends StatelessWidget {
  final CheckInModel item;
  const HistoryTile({super.key, required this.item});

  String _getTicketTypeName(TicketType type) {
    switch (type) {
      case TicketType.monthly: return 'Vé Tháng';
      case TicketType.daily: return 'Vé Ngày';
      case TicketType.multiPass: return 'Vé Lượt';
    }
  }
  
  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'trẻ em': return Colors.green[800]!;
      case 'học viên': return Colors.blue[800]!;
      case 'người lớn': 
      default: return Colors.orange[800]!;
    }
  }

  Color _getCategoryBgColor(String category) {
    switch (category.toLowerCase()) {
      case 'trẻ em': return Colors.green.withOpacity(0.1);
      case 'học viên': return Colors.blue.withOpacity(0.1);
      case 'người lớn': 
      default: return Colors.orange.withOpacity(0.1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (ctx) => HistoryDetailSheet(item: item),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 8,
              offset: const Offset(0, 2),
            )
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: item.isSuccess ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                item.isSuccess ? LucideIcons.checkCircle2 : LucideIcons.xCircle,
                color: item.isSuccess ? Colors.green : Colors.red,
                size: 20,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.name, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey[900])),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: _getCategoryBgColor(item.category),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          item.category, 
                          style: TextStyle(fontSize: 10, color: _getCategoryColor(item.category), fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(_getTicketTypeName(item.ticketType), style: TextStyle(fontSize: 12, color: Colors.purple[300])),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${item.time.hour}:${item.time.minute.toString().padLeft(2, '0')}',
                  style: TextStyle(color: Colors.blueGrey[900], fontWeight: FontWeight.bold, fontSize: 13),
                ),
                Text(
                  '${item.time.day.toString().padLeft(2, '0')}/${item.time.month.toString().padLeft(2, '0')}/${item.time.year}',
                  style: TextStyle(color: Colors.grey[500], fontSize: 11),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}