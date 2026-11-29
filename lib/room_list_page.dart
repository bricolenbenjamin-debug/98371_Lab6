import 'package:material_ui/material_ui.dart';

import 'fade_slide_in.dart';
import 'room_type.dart';

class RoomListPage extends StatefulWidget {
  const RoomListPage({
    super.key,
    required this.preferred,
    required this.guests,
    required this.checkIn,
  });

  final RoomPreference preferred;
  final int guests;
  final String checkIn;

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  late final List<RoomType> _rooms;

  @override
  void initState() {
    super.initState();
    _rooms = buildRooms(widget.preferred);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Choose Your Room')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Visual change 5: summary chips instead of plain text
            Wrap(
              spacing: 8,
              children: [
                Chip(
                  avatar: const Icon(Icons.calendar_month, size: 18),
                  label: Text('Check-in ${widget.checkIn}'),
                ),
                Chip(
                  avatar: const Icon(Icons.people, size: 18),
                  label: Text('${widget.guests} guests'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Animation 3: the room list fades and slides in
            FadeSlideIn(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: ExpansionPanelList(
                  expansionCallback: (int index, bool isExpanded) {
                    setState(() => _rooms[index].isExpanded = isExpanded);
                  },
                  children: _rooms.map<ExpansionPanel>((RoomType room) {
                    return ExpansionPanel(
                      isExpanded: room.isExpanded,
                      canTapOnHeader: true,
                      headerBuilder: (BuildContext context, bool isExpanded) {
                        return ListTile(
                          leading: CircleAvatar(
                            backgroundColor: scheme.primaryContainer,
                            foregroundColor: scheme.onPrimaryContainer,
                            child: Icon(room.icon),
                          ),
                          title: Text(room.name),
                          subtitle: Text('From RM ${room.price} a night'),
                        );
                      },
                      body: ListTile(title: Text(room.description)),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
