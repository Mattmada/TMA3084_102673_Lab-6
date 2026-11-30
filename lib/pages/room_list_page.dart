import 'package:material_ui/material_ui.dart';
import '../models/room.dart';

class RoomListPage extends StatefulWidget {
  const RoomListPage({super.key});

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  final List<Room> _rooms = getSampleRooms();

  double _maxPrice = 600;
  String _selectedRoomType = 'All';

  final Map<String, bool> _extraFacilities = {
    'Wi-Fi': true,
    'Breakfast': false,
    'Parking': false,
    'Swimming Pool': true,
  };

  final List<String> _roomTypes = ['All', 'Standard', 'Deluxe', 'Suite'];

  List<Room> get _filteredRooms {
    return _rooms.where((room) {
      final withinBudget = room.pricePerNight <= _maxPrice;
      final matchesType =
          _selectedRoomType == 'All' || room.type == _selectedRoomType;
      return withinBudget && matchesType;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final visibleRooms = _filteredRooms;

    return Scaffold(
      appBar: AppBar(title: const Text('Available Rooms')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Max Price Preference',
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'RM ${_maxPrice.round()} / night',
                          style: textTheme.titleSmall?.copyWith(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Slider(
                      value: _maxPrice,
                      min: 150,
                      max: 650,
                      divisions: 10,
                      label: 'RM ${_maxPrice.round()}',
                      onChanged: (value) {
                        setState(() => _maxPrice = value);
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Room Type',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    RadioGroup<String>(
                      groupValue: _selectedRoomType,
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _selectedRoomType = value);
                        }
                      },
                      child: Column(
                        children: _roomTypes
                            .map(
                              (type) => RadioListTile<String>(
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                title: Text(type),
                                value: type,
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Additional Facilities',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    ..._extraFacilities.keys.map(
                      (facility) => CheckboxListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: Text(facility),
                        value: _extraFacilities[facility],
                        onChanged: (checked) {
                          setState(() {
                            _extraFacilities[facility] = checked ?? false;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Matching Rooms (${visibleRooms.length})',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            if (visibleRooms.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Center(
                  child: Text('No rooms match your current filters.'),
                ),
              )
            else
              ExpansionPanelList(
                expansionCallback: (int index, bool isExpanded) {
                  setState(() {
                    visibleRooms[index].isExpanded = isExpanded;
                  });
                },
                children: visibleRooms.map((room) {
                  return ExpansionPanel(
                    canTapOnHeader: true,
                    isExpanded: room.isExpanded,
                    headerBuilder: (context, isExpanded) {
                      return ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            room.imagePath,
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Container(
                              width: 60,
                              height: 60,
                              color: colorScheme.surfaceContainerHighest,
                              child: Icon(Icons.bed, color: colorScheme.primary),
                            ),
                          ),
                        ),
                        title: Text(
                          room.name,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          '${room.type} • RM ${room.pricePerNight.toStringAsFixed(0)}/night',
                        ),
                      );
                    },
                    body: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            room.shortDescription,
                            style: textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(room.fullDetails, style: textTheme.bodyMedium),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: room.facilities
                                .map((f) => Chip(label: Text(f)))
                                .toList(),
                          ),
                          const SizedBox(height: 12),
                          FilledButton.tonal(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Selected ${room.name}'),
                                ),
                              );
                            },
                            child: const Text('Select Room'),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
          ],
        ),
      ),
    );
  }
}
