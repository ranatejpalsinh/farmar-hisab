/// Local season type used to suggest season names in the create form.
enum SeasonType {
  kharif,
  rabi,
  summer;

  String get displayName {
    switch (this) {
      case SeasonType.kharif:
        return 'Kharif';
      case SeasonType.rabi:
        return 'Rabi';
      case SeasonType.summer:
        return 'Summer';
    }
  }

  String suggestedName(int year) => '$displayName $year';
}
