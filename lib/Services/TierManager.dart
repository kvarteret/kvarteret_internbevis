import '../Models/User.dart';

class TierManager {
  static final TierManager _instance = TierManager._internal();

  factory TierManager() {
    return _instance;
  }

  TierManager._internal();

  //TODO: Her må vi bare ha en gjennomgang av hvilke grupper som hører til hvilket trinn og hva de heter / blir sendt som fra backend.
  final Map<int, List<String>> _tierAssignments = {
    1: ['Student'], // Studenter
    2: [
      'Studentkoret Blandede Akademikere',
      'Mannskoret Arme Riddere',
      'Studinekoret Sirenene'
    ], // BORG-medlemmer
    3: ['e-tjenesten', 'Immaturus'], // Interne på huset
    4: ['ekstern'], // Externe styremedlemmer
  };

  int getTierForGroup(String group) {
    for (var entry in _tierAssignments.entries) {
      if (entry.value.contains(group)) {
        return entry.key;
      }
    }
    return 1; // Default to Tier 1 if not found
  }

  int getHighestTier(List<InternKortVerv> aktiveVerv) {
    if (aktiveVerv.isEmpty) return 0;

    int maxTier = 0;
    for (var verv in aktiveVerv) {
      int vervTier = getTierForGroup(verv.gruppe);
      if (vervTier > maxTier) {
        maxTier = vervTier;
      }
    }
    return maxTier;
  }

  String getHighestTierGroup(List<InternKortVerv> aktiveVerv) {
    if (aktiveVerv.isEmpty) return '';

    int maxTier = 0;
    String highestGroup = '';
    for (var verv in aktiveVerv) {
      int vervTier = getTierForGroup(verv.gruppe);
      if (vervTier > maxTier) {
        maxTier = vervTier;
        highestGroup = verv.gruppe;
      }
    }
    return highestGroup;
  }
}
