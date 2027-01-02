class HubFocusMemory {
  static final Map<String, int> _store = {};
  static final Map<String, Object> _cinemaItems = {};
  static final Map<String, String> _cinemaRails = {};

  static int cinemaIndex(String key, List<Object> identities) {
    final identity = _cinemaItems[key];
    final index = identity == null ? -1 : identities.indexOf(identity);
    return index >= 0 ? index : getForHub(key, identities.length);
  }

  static void rememberCinemaItem(String key, Object identity) {
    _cinemaItems[key] = identity;
  }

  static String? cinemaRail(String page) => _cinemaRails[page];

  static void rememberCinemaRail(String page, String rail) {
    _cinemaRails[page] = rail;
  }

  static int getForHub(String key, int itemCount) {
    if (itemCount <= 0) return 0;
    final stored = _store[key] ?? 0;
    return stored.clamp(0, itemCount - 1);
  }

  static int? peek(String key) => _store[key];

  static void set(String key, int index) {
    if (index < 0) return;
    _store[key] = index;
  }

  static void clear(String key) {
    _store.remove(key);
    _cinemaItems.remove(key);
    _cinemaRails.remove(key);
  }

  static void clearAll() {
    _store.clear();
    _cinemaItems.clear();
    _cinemaRails.clear();
  }
}
