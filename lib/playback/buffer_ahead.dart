const bufferAheadWhole = -1;

/// The buffer ahead setting in seconds. 0 leaves the player's own amount and
/// [bufferAheadWhole] means the whole video.
int bufferAheadSeconds(String choice) =>
    choice == 'whole' ? bufferAheadWhole : int.tryParse(choice) ?? 0;
