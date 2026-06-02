import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../data/models/ticket_enums.dart';

class FilterBottomSheet extends StatefulWidget {
  final String? currentCategory;
  final TicketType? currentTicketType;
  final DateTime? currentDate;
  final Function(String?, TicketType?, DateTime?) onApply;
  final VoidCallback onClear;

  const FilterBottomSheet({
    super.key,
    this.currentCategory,
    this.currentTicketType,
    this.currentDate,
    required this.onApply,
    required this.onClear,
  });

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  String? _selectedCategory;
  TicketType? _selectedTicketType;
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.currentCategory;
    _selectedTicketType = widget.currentTicketType;
    _selectedDate = widget.currentDate;
  }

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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text('Lọc kết quả', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          
          const Text('Ngày Check-in', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: _selectedDate ?? DateTime.now(),
                firstDate: DateTime(2020),
                lastDate: DateTime(2100),
                builder: (context, child) {
                  return Theme(
                    data: Theme.of(context).copyWith(
                      colorScheme: const ColorScheme.light(
                        primary: Colors.blueAccent, // header background color
                        onPrimary: Colors.white, // header text color
                        onSurface: Colors.blueGrey, // body text color
                      ),
                      datePickerTheme: DatePickerThemeData(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      textButtonTheme: TextButtonThemeData(
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.blueAccent,
                          textStyle: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    child: child!,
                  );
                },
              );
              if (picked != null) {
                setState(() => _selectedDate = picked);
              }
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: _selectedDate != null ? Colors.blueAccent.withOpacity(0.08) : Colors.grey[50],
                border: Border.all(
                  color: _selectedDate != null ? Colors.blueAccent.withOpacity(0.5) : Colors.grey[300]!,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Icon(
                    LucideIcons.calendarDays, 
                    size: 22, 
                    color: _selectedDate != null ? Colors.blueAccent : Colors.grey[500],
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _selectedDate != null 
                          ? '${_selectedDate!.day.toString().padLeft(2,'0')}/${_selectedDate!.month.toString().padLeft(2,'0')}/${_selectedDate!.year}'
                          : 'Chọn ngày Check-in',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: _selectedDate != null ? FontWeight.bold : FontWeight.normal,
                        color: _selectedDate != null ? Colors.blueAccent[700] : Colors.grey[600],
                      ),
                    ),
                  ),
                  if (_selectedDate != null)
                    GestureDetector(
                      onTap: () => setState(() => _selectedDate = null),
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.blueAccent.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(LucideIcons.x, size: 14, color: Colors.blueAccent),
                      ),
                    )
                  else
                    Icon(LucideIcons.chevronRight, size: 20, color: Colors.grey[400]),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          const Text('Loại đối tượng', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: ['Người lớn', 'Trẻ em', 'Học viên'].map((cat) {
              final isSelected = _selectedCategory == cat;
              return ChoiceChip(
                label: Text(cat),
                selected: isSelected,
                onSelected: (selected) {
                  setState(() => _selectedCategory = selected ? cat : null);
                },
                selectedColor: Colors.blueAccent.withOpacity(0.2),
                labelStyle: TextStyle(color: isSelected ? Colors.blueAccent : Colors.grey[700]),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),

          const Text('Loại vé', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: TicketType.values.map((type) {
              final isSelected = _selectedTicketType == type;
              return ChoiceChip(
                label: Text(_getTicketTypeName(type)),
                selected: isSelected,
                onSelected: (selected) {
                  setState(() => _selectedTicketType = selected ? type : null);
                },
                selectedColor: Colors.blueAccent.withOpacity(0.2),
                labelStyle: TextStyle(color: isSelected ? Colors.blueAccent : Colors.grey[700]),
              );
            }).toList(),
          ),
          const SizedBox(height: 32),

          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    widget.onClear();
                    Navigator.pop(context);
                  },
                  child: const Text('Xóa bộ lọc'),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    widget.onApply(_selectedCategory, _selectedTicketType, _selectedDate);
                    Navigator.pop(context);
                  },
                  child: const Text('Áp dụng'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}