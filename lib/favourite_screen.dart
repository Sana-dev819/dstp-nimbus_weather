import 'package:flutter/material.dart';
import 'dashboard_screen.dart';

class FavoriteCity {
  final String name;
  final String temperature;
  final String country;
  String note;
  final IconData icon;
  final Color iconColor;

  FavoriteCity({
    required this.name,
    required this.temperature,
    required this.country,
    required this.note,
    required this.icon,
    required this.iconColor,
  });
}

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {

  final Color primaryColor = const Color(0xFF3267FF);
  final Color backgroundColor = const Color(0xFFF3F6FF);
  final Color darkColor = const Color(0xFF14264A);

  final List<FavoriteCity> favorites = [
    FavoriteCity(
      name: 'Karachi',
      temperature: '28°',
      country: 'Home town',
      note: '',
      icon: Icons.wb_sunny_outlined,
      iconColor: Colors.orange,
    ),
    FavoriteCity(
      name: 'Tokyo',
      temperature: '17°',
      country: 'Japan · Asia',
      note: 'Trip in spring',
      icon: Icons.cloud_outlined,
      iconColor: Colors.blue,
    ),
  ];

  void addFavorite() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return FavoriteBottomSheet(
          onSave: (note) {
            setState(() {
              favorites.add(
                FavoriteCity(
                  name: 'Paris',
                  temperature: '15°',
                  country: 'France · Europe',
                  note: note,
                  icon: Icons.cloud_outlined,
                  iconColor: Colors.blue,
                ),
              );
            });
          },
        );
      },
    );
  }

  void editFavorite(int index) {
    final city = favorites[index];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return FavoriteBottomSheet(
          cityName: city.name,
          country: city.country,
          initialNote: city.note,
          isEditing: true,
          onSave: (note) {
            setState(() {
              favorites[index].note = note;
            });
          },
        );
      },
    );
  }

  void deleteFavorite(int index) {
    final city = favorites[index];

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                Container(
                  height: 55,
                  width: 55,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFE9EA),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.delete_outline,
                    color: Color(0xFFFF4B55),
                    size: 28,
                  ),
                ),

                const SizedBox(height: 14),

                Text(
                  'Remove ${city.name}?',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: darkColor,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  'This deletes "${city.note.isEmpty ? city.name : city.note}" from your favorites.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.5,
                    color: Color(0xFF71809C),
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 44,
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        favorites.removeAt(index);
                      });

                      Navigator.pop(dialogContext);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE9454D),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Delete',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 9),

                SizedBox(
                  width: double.infinity,
                  height: 44,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(
                        color: Color(0xFFE5EBF8),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                        color: Color(0xFF14264A),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    final screenWidth = MediaQuery.of(context).size.width;
    final contentWidth = screenWidth > 900 ? 760.0 : screenWidth;

    return Scaffold(
      backgroundColor: backgroundColor,

      body: SafeArea(
        child: Center(
          child: SizedBox(
            width: contentWidth,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 22,
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      Text(
                        'Favorites',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: darkColor,
                        ),
                      ),

                      ElevatedButton.icon(
                        onPressed: addFavorite,
                        icon: const Icon(
                          Icons.add,
                          size: 17,
                        ),
                        label: const Text(
                          'Add',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(22),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 5),

                  Text(
                    '${favorites.length} saved cities',
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF71809C),
                    ),
                  ),

                  const SizedBox(height: 22),

                  Expanded(
                    child: favorites.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.favorite_border,
                                  size: 55,
                                  color: Color(0xFF9BAAC8),
                                ),
                                const SizedBox(height: 15),
                                Text(
                                  'No favorite cities yet',
                                  style: TextStyle(
                                    fontSize: 17,
                                    color: darkColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 7),
                                const Text(
                                  'Add your favorite city to see it here.',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Color(0xFF71809C),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : ListView.separated(
                            itemCount: favorites.length,

                            separatorBuilder: (context, index) {
                              return const SizedBox(height: 13);
                            },

                            itemBuilder: (context, index) {

                              final city = favorites[index];

                              return Container(
                                height: 88,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 10,
                                ),

                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(15),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.035),
                                      blurRadius: 9,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),

                                child: Row(
                                  children: [

                                    Container(
                                      height: 52,
                                      width: 52,
                                      decoration: BoxDecoration(
                                        color: city.iconColor == Colors.orange
                                            ? const Color(0xFFFFF2D5)
                                            : const Color(0xFFE8EEFF),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Icon(
                                        city.icon,
                                        color: city.iconColor,
                                        size: 27,
                                      ),
                                    ),

                                    const SizedBox(width: 14),

                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [

                                          Text(
                                            '${city.name} ${city.temperature}',
                                            style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                              color: darkColor,
                                            ),
                                          ),

                                          const SizedBox(height: 5),

                                          Row(
                                            children: [

                                              const Icon(
                                                Icons.edit,
                                                size: 12,
                                                color: Color(0xFF71809C),
                                              ),

                                              const SizedBox(width: 5),

                                              Expanded(
                                                child: Text(
                                                  city.note.isEmpty
                                                      ? city.country
                                                      : city.note,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                    color: Color(0xFF71809C),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),

                                    _smallButton(
                                      icon: Icons.edit,
                                      color: const Color(0xFF3267FF),
                                      bgColor: const Color(0xFFE8EEFF),
                                      onTap: () {
                                        editFavorite(index);
                                      },
                                    ),

                                    const SizedBox(width: 9),

                                    _smallButton(
                                      icon: Icons.delete_outline,
                                      color: const Color(0xFFFF4B55),
                                      bgColor: const Color(0xFFFFE9EA),
                                      onTap: () {
                                        deleteFavorite(index);
                                      },
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _smallButton({
    required IconData icon,
    required Color color,
    required Color bgColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(9),
      child: Container(
        height: 34,
        width: 34,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Icon(
          icon,
          size: 18,
          color: color,
        ),
      ),
    );
  }
}

class FavoriteBottomSheet extends StatefulWidget {

  final Function(String) onSave;
  final String cityName;
  final String country;
  final String initialNote;
  final bool isEditing;

  const FavoriteBottomSheet({
    super.key,
    required this.onSave,
    this.cityName = 'Paris',
    this.country = 'France · Europe',
    this.initialNote = 'Honeymoon trip',
    this.isEditing = false,
  });

  @override
  State<FavoriteBottomSheet> createState() =>
      _FavoriteBottomSheetState();
}

class _FavoriteBottomSheetState extends State<FavoriteBottomSheet> {

  late TextEditingController noteController;

  @override
  void initState() {
    super.initState();

    noteController = TextEditingController(
      text: widget.initialNote,
    );
  }

  @override
  void dispose() {
    noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 12,
        bottom: MediaQuery.of(context).viewInsets.bottom + 22,
      ),

      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Center(
            child: Container(
              height: 4,
              width: 45,
              decoration: BoxDecoration(
                color: const Color(0xFFD4DCF0),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),

          const SizedBox(height: 17),

          Text(
            widget.isEditing
                ? 'Edit Favorite'
                : 'Save to favorites',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF14264A),
            ),
          ),

          const SizedBox(height: 18),

          Container(
            height: 62,
            padding: const EdgeInsets.symmetric(horizontal: 13),
            decoration: BoxDecoration(
              color: const Color(0xFFF2F6FF),
              borderRadius: BorderRadius.circular(12),
            ),

            child: Row(
              children: [

                Container(
                  height: 42,
                  width: 42,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE5EDFF),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.cloud_outlined,
                    color: Color(0xFF3267FF),
                    size: 25,
                  ),
                ),

                const SizedBox(width: 12),

                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      widget.cityName,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF14264A),
                      ),
                    ),

                    const SizedBox(height: 3),

                    Text(
                      widget.country,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF71809C),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 15),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              const Text(
                'Note (optional)',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF71809C),
                ),
              ),

              ValueListenableBuilder<TextEditingValue>(
                valueListenable: noteController,
                builder: (context, value, child) {
                  return Text(
                    '${value.text.length}/128',
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF71809C),
                    ),
                  );
                },
              ),
            ],
          ),

          const SizedBox(height: 7),

          TextField(
            controller: noteController,
            maxLength: 128,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF14264A),
            ),
            decoration: InputDecoration(
              counterText: '',
              hintText: 'Add a note...',
              hintStyle: const TextStyle(
                fontSize: 13,
                color: Color(0xFF8A97B0),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 14,
              ),
              filled: true,
              fillColor: Colors.white,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(11),
                borderSide: const BorderSide(
                  color: Color(0xFFDCE5FA),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(11),
                borderSide: const BorderSide(
                  color: Color(0xFF3267FF),
                ),
              ),
            ),
          ),

          const SizedBox(height: 14),

          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              onPressed: () {
                widget.onSave(noteController.text.trim());
                Navigator.pop(context);
              },

              icon: const Icon(
                Icons.favorite_border,
                size: 18,
              ),

              label: Text(
                widget.isEditing
                    ? 'Update favorite'
                    : 'Save to favorites',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),

              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF3267FF),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(11),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
