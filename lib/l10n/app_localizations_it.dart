// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'CoC Analytics';

  @override
  String get language => 'Lingua';

  @override
  String get languageEs => 'Español';

  @override
  String get languageEn => 'English';

  @override
  String get languagePt => 'Português';

  @override
  String get languageFr => 'Français';

  @override
  String get languageIt => 'Italiano';

  @override
  String get navHome => 'Home';

  @override
  String get navProfile => 'Profilo';

  @override
  String get navSettings => 'Impostazioni';

  @override
  String get searchClanPlaceholder => 'Cerca clan';

  @override
  String get welcomeSignUpOrLogin => 'Registrati o Accedi';

  @override
  String get welcomeGreeting => 'Benvenuto, ';

  @override
  String get loginTitle => 'Accedi';

  @override
  String get loginNoAccountPrompt => 'Non hai un account?';

  @override
  String get loginCreateAccountAction => 'Creane uno ora!';

  @override
  String get signUpTitle => 'Registrati';

  @override
  String get signUpHasAccountPrompt => 'Hai già un account?';

  @override
  String get signUpLoginAction => 'Accedi ora!';

  @override
  String get emailPlaceholder => 'E-mail';

  @override
  String get passwordPlaceholder => 'Password';

  @override
  String get namePlaceholder => 'Nome';

  @override
  String get signInButton => 'Accedi';

  @override
  String get createAccountButton => 'Crea account';

  @override
  String get signingIn => 'Accesso…';

  @override
  String get signingUp => 'Creazione account…';

  @override
  String get authFieldsRequired => 'Compila tutti i campi.';

  @override
  String get signOutButton => 'Esci';

  @override
  String get signOutConfirmMessage => 'Vuoi davvero uscire?';

  @override
  String get accountMenuTooltip => 'Account';

  @override
  String get unlinkPlayerButton => 'Scollega giocatore';

  @override
  String get unlinkPlayerTitle => 'Scollega giocatore';

  @override
  String get unlinkPlayerMessage =>
      'Verrà rimosso il collegamento al tuo giocatore di Clash of Clans. Potrai collegare un altro tag dopo.';

  @override
  String get cancel => 'Annulla';

  @override
  String get linkPlayerTitle => 'Collega il tuo giocatore';

  @override
  String get linkPlayerSubtitle =>
      'Inserisci il tuo tag giocatore di Clash of Clans per caricare le tue statistiche. Se non giochi, puoi continuare senza collegare.';

  @override
  String get linkPlayerAltHelp =>
      'Non hai il gioco installato? Cerca il tuo clan, scegli il tuo nome e verifica con l\'API Token. Se non giochi, puoi continuare senza collegare.';

  @override
  String get linkPlayerTagPlaceholder => 'Tag del giocatore (#ABC123)';

  @override
  String get linkPlayerTagRequired => 'Inserisci il tuo tag giocatore.';

  @override
  String get linkPlayerTagHelp =>
      'In Clash of Clans:\nApri il profilo (icona del villaggio), vai su «Il mio profilo» e copia il tag sotto il tuo nome.';

  @override
  String get linkPlayerTokenPlaceholder => 'API Token';

  @override
  String get linkPlayerTokenRequired => 'Inserisci l\'API Token del gioco.';

  @override
  String get linkPlayerTokenHelp =>
      'In Clash of Clans:\nVai su Impostazioni → Altre impostazioni, trova la sezione «API Token» e tocca «SHOW» per visualizzarlo e copiarlo.';

  @override
  String get linkPlayerSeeGuide => 'Vedi guida';

  @override
  String get linkPlayerTokenInvalid =>
      'L\'API Token non è valido per questo tag. Generane uno nuovo nel gioco e riprova.';

  @override
  String get linkPlayerPickMemberFirst =>
      'Scegli prima il tuo giocatore dall\'elenco.';

  @override
  String linkPlayerVerifySelected(String name, String tag) {
    return 'Verifica $name ($tag)';
  }

  @override
  String get linkPlayerButton => 'Verifica e collega';

  @override
  String get linkingPlayer => 'Verifica…';

  @override
  String get linkPlayerSkip => 'Continua senza collegare';

  @override
  String get guestHomeUnlinkedTag => 'Non collegato';

  @override
  String get guestHomeLinkCta => 'Collega il mio giocatore';

  @override
  String get guestHomeStatsHint =>
      'Collega il tuo giocatore per vedere le tue statistiche.';

  @override
  String get guestHomeCompareHint =>
      'Collega il tuo giocatore per confrontarti con altri.';

  @override
  String get guestHomeClanHint =>
      'Collega il tuo giocatore per vedere il tuo clan.';

  @override
  String get guestHomeCategoriesHint =>
      'Collega il tuo giocatore per vedere truppe, eroi e altro.';

  @override
  String get linkPlayerModeTag => 'Per tag';

  @override
  String get linkPlayerModeClan => 'Per clan';

  @override
  String get linkPlayerSearchClan => 'Cerca clan';

  @override
  String get linkPlayerClanQueryHint =>
      'Per nome: almeno 3 lettere. Per tag: includi # (es. #2GQYGPLOC).';

  @override
  String get linkPlayerPickClan => 'Scegli il tuo clan';

  @override
  String linkPlayerClanCount(int count) {
    return '$count clan';
  }

  @override
  String linkPlayerMemberCount(int count) {
    return '$count giocatori';
  }

  @override
  String get linkPlayerPickMember => 'Scegli il tuo giocatore';

  @override
  String get linkPlayerLookupOnline => 'Cerca tag online';

  @override
  String get browseHomeTitle => 'Esplora';

  @override
  String get browseHomeSubtitle =>
      'Cerca clan o consulta qualsiasi giocatore. Collega il tuo quando vuoi vedere le tue statistiche.';

  @override
  String get browseLookupPlayerTitle => 'Cerca un giocatore';

  @override
  String get browseLookupPlayerButton => 'Vedi giocatore';

  @override
  String get browseLinkPlayerCta => 'Collega il mio giocatore';

  @override
  String get termsAndConditions => 'Termini e condizioni d\'uso';

  @override
  String get googleSignIn => 'Accedi con Google';

  @override
  String get retry => 'Riprova';

  @override
  String get dataRefreshing => 'Aggiornamento dati…';

  @override
  String get dataUpdatedJustNow => 'Aggiornato ora';

  @override
  String dataUpdatedAgo(int minutes) {
    return 'Aggiornato $minutes min fa';
  }

  @override
  String get dataRefreshFailed =>
      'Impossibile aggiornare. Mostro i dati salvati.';

  @override
  String get playerErrorForbiddenHint =>
      'Se vedi \"Forbidden\", aggiorna COC_KEY nel file .env con una chiave API valida da developer.clashofclans.com';

  @override
  String get apiErrorPlayerNotFound =>
      'Nessun giocatore trovato con quel tag. Controlla che sia scritto correttamente.';

  @override
  String get apiErrorBadRequest =>
      'Richiesta non valida. Controlla il tag e riprova.';

  @override
  String get apiErrorUnauthorized =>
      'Non autorizzato. Controlla la configurazione dell\'API.';

  @override
  String get apiErrorForbidden =>
      'Accesso negato. Controlla la chiave API nel file .env.';

  @override
  String get apiErrorRateLimited =>
      'Troppe richieste. Attendi un momento e riprova.';

  @override
  String get apiErrorServer =>
      'Il server non è disponibile. Riprova più tardi.';

  @override
  String get apiErrorNetwork =>
      'Errore di connessione. Controlla la tua connessione.';

  @override
  String get apiErrorUnexpected =>
      'Si è verificato un errore imprevisto. Riprova.';

  @override
  String get yourStats => 'Le Tue Statistiche';

  @override
  String get seeAll => 'Vedi tutte';

  @override
  String get compare => 'Confronta';

  @override
  String get open => 'Apri';

  @override
  String get yourClan => 'Il Tuo Clan';

  @override
  String get seeMore => 'Vedi altro';

  @override
  String get playerNotInClan => 'Questo giocatore non è in un clan.';

  @override
  String get categories => 'Categorie';

  @override
  String get categoryTroops => 'Truppe';

  @override
  String get categoryBuildings => 'Edifici';

  @override
  String get categoryHeroes => 'Eroi';

  @override
  String get categorySpells => 'Incantesimi';

  @override
  String get categoryCollapseHint =>
      'Tocca un\'intestazione per comprimere o espandere una sezione.';

  @override
  String get noTroopsRegistered => 'Nessuna truppa registrata.';

  @override
  String get noSpellsRegistered => 'Nessun incantesimo registrato.';

  @override
  String get noBuildingsRegistered => 'Nessun edificio registrato.';

  @override
  String get noHeroesOrEquipmentRegistered =>
      'Nessun eroe o equipaggiamento registrato.';

  @override
  String get equipment => 'Equipaggiamento';

  @override
  String get superTroopActive => 'Super attiva';

  @override
  String get superTroopActiveBadge => 'SUPER';

  @override
  String get levelPerUnit => 'Livello per unità';

  @override
  String get noUnitsToCompare => 'Nessuna unità in comune da confrontare.';

  @override
  String get troopsInProfile => 'truppe nel tuo profilo';

  @override
  String get buildingsInVillage => 'edifici nel tuo villaggio';

  @override
  String get heroesAndEquipment => 'eroi e equipaggiamento';

  @override
  String get spellsInProfile => 'incantesimi nel tuo profilo';

  @override
  String get troopsAndUnits => 'Truppe e unità';

  @override
  String get troopsLoadError => 'Impossibile caricare le truppe.';

  @override
  String get compareTitle => 'CONFRONTA';

  @override
  String get compareSelfError => 'Non puoi confrontarti con te stesso';

  @override
  String get compareRecentSearches => 'Ricerche recenti';

  @override
  String get compareClearRecent => 'Cancella';

  @override
  String get compareNoRecentMatches =>
      'Nessuna corrispondenza nella cronologia';

  @override
  String get opponentDefaultName => 'Rivale';

  @override
  String get versus => 'VS';

  @override
  String get compareTabSummary => 'Riepilogo';

  @override
  String get compareTabStats => 'Statistiche';

  @override
  String get compareTabAchievements => 'Traguardi';

  @override
  String get compareTabTroops => 'Truppe';

  @override
  String get opponentTagHint => 'Tag del rivale (#ABC123)';

  @override
  String get search => 'Cerca';

  @override
  String get compareEnterTagPrompt =>
      'Inserisci il tag del rivale nella barra di ricerca sopra.';

  @override
  String get clanMates => 'COMPAGNI DI CLAN';

  @override
  String get compareNoClanHint =>
      'L\'API Supercell non espone la lista amici del gioco. Senza clan, puoi confrontare solo per tag.';

  @override
  String compareClanMatesHint(String clanName) {
    return 'L\'API non include gli amici del gioco; qui puoi confrontarti con i membri di $clanName.';
  }

  @override
  String clanMateSubtitle(String tag, int th, int trophies) {
    return '$tag · TH$th · $trophies trofei';
  }

  @override
  String get versusSeparator => ' vs ';

  @override
  String get pickOpponent => 'Scegli un rivale';

  @override
  String get comparePreviewSubtitle => 'TRUPPE · STATISTICHE · TRAGUARDI';

  @override
  String get changeOpponent => 'Cambia rivale';

  @override
  String get currentOpponent => 'Rivale attuale';

  @override
  String get compareQuickSwitch => 'Clan del rivale';

  @override
  String get statsTitle => 'STATISTICHE';

  @override
  String get stats => 'Statistiche';

  @override
  String get warLog => 'Registro guerre';

  @override
  String clanMembersCount(int count) {
    return 'Membri del clan ($count)';
  }

  @override
  String get levelTownHall => 'Livello municipio';

  @override
  String get levelBuilderHall => 'Livello base costruttore';

  @override
  String get levelClanCapital => 'Capitale del clan';

  @override
  String get league => 'Lega';

  @override
  String get contributions => 'Contributi';

  @override
  String levelLabel(int level) {
    return 'Lv. $level';
  }

  @override
  String get troopGroupElixir => 'Elixir';

  @override
  String get troopGroupDarkElixir => 'Elixir nero';

  @override
  String get troopGroupBuilderBase => 'Base costruttore';

  @override
  String get troopGroupSiege => 'Macchine d\'assedio';

  @override
  String get troopGroupPets => 'Animali';

  @override
  String get troopGroupOther => 'Altre truppe';

  @override
  String get spellGroupElixir => 'Elixir';

  @override
  String get spellGroupDarkElixir => 'Elixir nero';

  @override
  String get spellGroupOther => 'Altri incantesimi';

  @override
  String get buildingGroupMain => 'Principali';

  @override
  String get buildingGroupDefense => 'Difese';

  @override
  String get buildingGroupResource => 'Risorse';

  @override
  String get buildingGroupArmy => 'Esercito';

  @override
  String get buildingGroupTraps => 'Trappole';

  @override
  String get buildingGroupBuilderBase => 'Base costruttore';

  @override
  String get mainTownHall => 'Municipio principale';

  @override
  String get builderBaseSection => 'Base costruttore';

  @override
  String get clanAndDonations => 'Clan e donazioni';

  @override
  String get legendLeague => 'Lega leggenda';

  @override
  String get trophies => 'Trofei';

  @override
  String get warStars => 'Stelle guerra';

  @override
  String get attackWins => 'Vittorie attacco';

  @override
  String get defenseWins => 'Vittorie difesa';

  @override
  String get warPreference => 'Preferenza guerra';

  @override
  String get donations => 'Donazioni';

  @override
  String get donationsReceived => 'Ricevute';

  @override
  String get role => 'Ruolo';

  @override
  String get clan => 'Clan';

  @override
  String get townHall => 'Municipio';

  @override
  String get experience => 'Esperienza';

  @override
  String get bestRecord => 'Miglior record';

  @override
  String get legendTrophies => 'Trofei leggenda';

  @override
  String get currentSeason => 'Stagione attuale';

  @override
  String get previousSeason => 'Stagione precedente';

  @override
  String get bestSeason => 'Miglior stagione';

  @override
  String get playerLabels => 'Etichette';

  @override
  String get equippedEquipment => 'Equipaggiamento equipaggiato';

  @override
  String get warResultWin => 'Vittoria';

  @override
  String get warResultLose => 'Sconfitta';

  @override
  String get warResultTie => 'Pareggio';

  @override
  String get warLogEmpty => 'Nessuna guerra recente nel registro.';

  @override
  String get warLogLoadError => 'Impossibile caricare il registro di guerra.';

  @override
  String get capitalRaidsEmpty => 'Nessun assalto recente alla capitale.';

  @override
  String get capitalRaidsLoadError =>
      'Impossibile caricare la cronologia assalti.';

  @override
  String get capitalRaidLoot => 'Bottino totale';

  @override
  String get capitalRaidRaids => 'Assalti';

  @override
  String get capitalRaidAttacks => 'Attacchi';

  @override
  String get capitalRaidDistricts => 'Distretti nemici';

  @override
  String get capitalRaidRanking => 'Classifica del weekend';

  @override
  String capitalRaidMemberAttacks(int count) {
    return '$count attacchi';
  }

  @override
  String get achievementsHomeVillage => 'Traguardi · Principale';

  @override
  String get achievementsBuilderVillage => 'Traguardi · Costruttore';

  @override
  String get noHomeAchievements => 'Nessun traguardo del villaggio principale.';

  @override
  String get noBuilderAchievements => 'Nessun traguardo costruttore.';

  @override
  String get homeVillageAchievements => 'Traguardi villaggio principale';

  @override
  String get builderVillageAchievements => 'Traguardi costruttore';

  @override
  String get trophiesBB => 'Trofei BC';

  @override
  String get leagueBB => 'Lega BC';

  @override
  String get clanContribution => 'Contributo al clan';

  @override
  String get donated => 'Donate';

  @override
  String get received => 'Ricevute';

  @override
  String get clanWarLeague => 'Lega guerra clan';

  @override
  String get totalPoints => 'Punti totali';

  @override
  String get location => 'Posizione';

  @override
  String get chatLanguage => 'Lingua chat';

  @override
  String get clanType => 'Tipo';

  @override
  String get familyFriendly => 'Adatto alle famiglie';

  @override
  String get familyFriendlyYes => 'Sì';

  @override
  String get familyFriendlyNo => 'No';

  @override
  String get playerHouse => 'Casa del giocatore';

  @override
  String get playerHouseEmpty => 'Nessun pezzo della casa configurato.';

  @override
  String get houseTypeGround => 'Suolo';

  @override
  String get houseTypeRoof => 'Tetto';

  @override
  String get houseTypeWalls => 'Muri';

  @override
  String get houseTypeDecoration => 'Decorazione';

  @override
  String get houseTypeFoot => 'Base';

  @override
  String get houseTypeUnknown => 'Pezzo';

  @override
  String houseElementId(int id) {
    return 'ID $id';
  }

  @override
  String get requiredTrophies => 'Trofei richiesti';

  @override
  String get requiredTownHall => 'Municipio richiesto';

  @override
  String get wins => 'Vittorie';

  @override
  String get ties => 'Pareggi';

  @override
  String get losses => 'Sconfitte';

  @override
  String get winStreak => 'Serie';

  @override
  String get unitCategoryTroop => 'Truppa';

  @override
  String get unitCategoryHero => 'Eroe';

  @override
  String get unitCategorySpell => 'Incantesimo';

  @override
  String get unitCategoryEquipment => 'Equipaggiamento';

  @override
  String get unitCategoryBuilding => 'Edificio';

  @override
  String get locked => 'Bloccato';

  @override
  String get maxLevel => 'Livello max';

  @override
  String get currentLevel => 'Livello attuale';

  @override
  String get globalMax => 'Max globale';

  @override
  String get yourTownHall => 'Il tuo municipio';

  @override
  String get maxInVillage => 'Max nel tuo villaggio';

  @override
  String get unlockAt => 'Sblocco';

  @override
  String get totalLevels => 'Livelli totali';

  @override
  String get level => 'Livello';

  @override
  String get maximum => 'Massimo';

  @override
  String get villageLabel => 'Villaggio';

  @override
  String get health => 'Punti ferita';

  @override
  String get housingSpace => 'Spazio';

  @override
  String get compareCompleted => 'Completati';

  @override
  String get starsEarned => 'Stelle guadagnate';

  @override
  String get yourProgress => 'Il tuo progresso';

  @override
  String get rival => 'Rivale';

  @override
  String get you => 'Tu';

  @override
  String get unlocked => 'Sbloccate';

  @override
  String headToHeadCount(int count) {
    return 'Testa a testa ($count)';
  }

  @override
  String get levelPerTroop => 'Livello per truppa';

  @override
  String get noSharedTroops => 'Nessuna truppa in comune da confrontare.';

  @override
  String get comparativeProfile => 'PROFILO COMPARATIVO';

  @override
  String tiesCount(int count) {
    return '$count pareggi';
  }

  @override
  String winsCount(int count) {
    return '$count vittorie';
  }

  @override
  String get whereYouLead => 'DOVE SEI AVANTI';

  @override
  String get whereTheyLead => 'DOVE È AVANTI';

  @override
  String get noClearAdvantages =>
      'Nessun vantaggio chiaro in questo confronto.';

  @override
  String get compareGroupTownHall => 'Municipio';

  @override
  String get compareGroupBuilder => 'Costruttore';

  @override
  String get compareGroupClan => 'Clan';

  @override
  String get unitDetailStatus => 'Stato';

  @override
  String get unitDetailStats => 'Statistiche';

  @override
  String get unitDetailProgress => 'Progresso';

  @override
  String get unitDetailHighlights => 'In evidenza';

  @override
  String get unitDetailDescription => 'Descrizione';

  @override
  String get unitDetailContext => 'Contesto nel tuo villaggio';

  @override
  String get searchClanQueryHint => 'Nome o tag con # (es. #2GQYGPLOC)';

  @override
  String get comparePlayersPromo => 'CONFRONTA GIOCATORI';

  @override
  String get comparePlayersSubtitle =>
      'Statistiche, grafici e obiettivi testa a testa.';

  @override
  String get warPreferenceIn => 'In guerra';

  @override
  String get warPreferenceOut => 'Fuori guerra';

  @override
  String townHallBanner(int level, String suffix) {
    return 'MUNICIPIO $level$suffix';
  }

  @override
  String experienceLevelLine(int level) {
    return 'Livello esperienza $level';
  }

  @override
  String warFrequencyLabel(String frequency) {
    return 'Frequenza guerra: $frequency';
  }

  @override
  String get searchClansField => 'Cerca clan';

  @override
  String get searchClanNoResults => 'Nessun clan trovato';

  @override
  String get rankInClan => 'CLASSIFICA CLAN';

  @override
  String clanPosition(int rank) {
    return 'Posizione #$rank';
  }

  @override
  String get noRankChange => 'Nessun cambiamento';

  @override
  String get donationActivityNone =>
      'Nessuna attività di donazioni questa stagione.';

  @override
  String donationBalance(int donatePct, int receivePct) {
    return 'Bilancio $donatePct% donazioni · $receivePct% ricevute';
  }

  @override
  String get compareStatsTitle => 'Confronta statistiche';

  @override
  String get compareStatsSubtitle =>
      'Grafici, obiettivi e truppe testa a testa.';

  @override
  String get donationsShort => 'Don.';

  @override
  String get receivedShort => 'Ric.';

  @override
  String get completed => 'Completato';

  @override
  String totalAvailable(int you, int them) {
    return 'Totale disponibile: $you vs $them';
  }

  @override
  String maximumVs(int you, int them) {
    return 'Massimo: $you vs $them';
  }

  @override
  String get warLogTabCapital => 'Capitale';

  @override
  String get warLogPrivateHint =>
      'La cronologia dettagliata delle guerre è privata in questo clan.';

  @override
  String get warLeagueLabel => 'Lega guerra';

  @override
  String get warFrequencyShort => 'Frequenza';

  @override
  String get winStreakLabel => 'Serie di vittorie';

  @override
  String get totalWarsLabel => 'Totale guerre';

  @override
  String get winRateLabel => 'Percentuale vittorie';

  @override
  String get builderPointsLabel => 'Punti costruttore';

  @override
  String get requiredTrophiesLabel => 'Trofei richiesti';

  @override
  String get membersLabel => 'Membri';

  @override
  String get builderWarComingSoon =>
      'Dettagli guerre base costruttore in arrivo.';

  @override
  String get capitalPointsLabel => 'Punti capitale';

  @override
  String get capitalLeagueLabel => 'Lega capitale';

  @override
  String get capitalHallLevelLabel => 'Livello Capital Hall';

  @override
  String get capitalDistrictsLabel => 'Distretti';

  @override
  String get clanLevelLabel => 'Livello clan';

  @override
  String get capitalRaidsComingSoon => 'Cronologia assalti capitale in arrivo.';

  @override
  String get warLogPrivateFooter =>
      'Le guerre individuali non sono visibili perché il registro è privato.';

  @override
  String get unlockedStatus => 'Sbloccato';

  @override
  String get availableInVillage => 'Disponibile nel tuo villaggio';

  @override
  String get notYetAvailable => 'Non ancora disponibile';

  @override
  String levelInProfile(int current, int max) {
    return 'Livello $current di $max nel tuo profilo.';
  }

  @override
  String canUpgradeToLevel(int hall, int max) {
    return 'Con Municipio $hall puoi salire fino al livello $max.';
  }

  @override
  String unlocksAtTownHall(int level) {
    return 'Si sblocca con Municipio livello $level.';
  }

  @override
  String categoryPrefix(String name) {
    return 'Categoria: $name';
  }

  @override
  String get maxLevelReachedHeadline => 'Livello massimo raggiunto';

  @override
  String get inProgressHeadline => 'In corso';

  @override
  String get notUnlockedHeadline => 'Non sbloccato';

  @override
  String get allUpgradesCompleted =>
      'Hai completato tutti i miglioramenti disponibili nell\'API.';

  @override
  String levelsToMax(int remaining, int max) {
    return 'Mancano $remaining livelli al massimo ($max).';
  }

  @override
  String get researchWhenUnlocked =>
      'Ricerca nel laboratorio quando sblocchi questa unità.';

  @override
  String get damagePerSec => 'Danno/s';

  @override
  String get healPerSec => 'Cura/s';

  @override
  String nextUpgradeLab(int level) {
    return 'Prossimo miglioramento richiede laboratorio lv. $level';
  }

  @override
  String estimatedCost(String cost) {
    return 'Costo stimato: $cost';
  }

  @override
  String resourceHighlight(String resource) {
    return 'Risorsa: $resource';
  }

  @override
  String levelOfMaxShort(int current, int max) {
    return 'Livello $current di $max.';
  }

  @override
  String get unitNotUnlocked => 'Questa unità non è ancora sbloccata.';

  @override
  String availableAtCurrentTH(int level) {
    return 'Disponibile con il tuo municipio attuale (TH $level).';
  }

  @override
  String requiresTownHallLevel(int level) {
    return 'Richiede Municipio livello $level.';
  }

  @override
  String levelSlashMax(int current, int max) {
    return 'Livello $current / $max';
  }

  @override
  String get maxLevelReachedMessage => 'Hai raggiunto il livello massimo.';

  @override
  String levelsRemainingMessage(int count) {
    return 'Mancano $count livelli per completare.';
  }

  @override
  String upToLevel(int level) {
    return 'Fino a lv. $level';
  }

  @override
  String get available => 'Disponibile';

  @override
  String requiresTownHallShort(int level) {
    return 'TH $level+';
  }

  @override
  String get villageHomeShort => 'Principale';

  @override
  String get warLogTabHome => 'Municipio';

  @override
  String get warLogTabBuilder => 'Costruttore';

  @override
  String get roleLeader => 'Leader';

  @override
  String get roleCoLeader => 'Co-Leader';

  @override
  String get roleElder => 'Anziano';

  @override
  String get roleMember => 'Membro';

  @override
  String get unitDetailDetails => 'DETTAGLI';

  @override
  String townHallShort(int level) {
    return 'TH $level';
  }

  @override
  String get warNowTitle => 'Adesso';

  @override
  String get warNowNotInWar => 'Nessuna guerra in corso';

  @override
  String get warNowPrivate => 'Il registro guerre di questo clan è privato.';

  @override
  String get warNowLoadError => 'Impossibile caricare la guerra.';

  @override
  String get warNowPreparation => 'Preparazione';

  @override
  String get warNowInWar => 'In guerra';

  @override
  String get warNowEnded => 'Guerra terminata';

  @override
  String warNowStartsIn(String time) {
    return 'Inizia tra $time';
  }

  @override
  String warNowEndsIn(String time) {
    return 'Finisce tra $time';
  }

  @override
  String warNowAttacksLeft(int count) {
    return '$count attacchi rimasti';
  }

  @override
  String warNowYourRank(int rank, int total) {
    return 'Posto $rank di $total';
  }

  @override
  String warNowStarsLine(int stars, String destruction) {
    return '$stars stelle · $destruction%';
  }

  @override
  String get warRoomTitle => 'Sala di guerra';

  @override
  String get warRoomYourAttacks => 'I tuoi attacchi';

  @override
  String get warRoomNoAttacksYet => 'Non hai ancora attaccato';

  @override
  String warRoomAttackLine(int stars, String destruction) {
    return '$stars stelle · $destruction%';
  }

  @override
  String get warRoomClanAttacks => 'Attacchi del clan';

  @override
  String get warRoomRanking => 'Classifica';

  @override
  String get warRoomYourPlace => 'Il tuo posto';

  @override
  String warRoomAttacksUsed(int used, int total) {
    return '$used/$total attacchi';
  }

  @override
  String get rivalCardTitle => 'Rivale';

  @override
  String get rivalCardEmpty => 'Fissa un rivale da Confronta';

  @override
  String get rivalPinLabel => 'Fissa';

  @override
  String get rivalUnpinLabel => 'Rimuovi';

  @override
  String get rivalCardPin => 'Fissa rivale';

  @override
  String get rivalCardPinned => 'Rivale fissato';

  @override
  String get rivalCardUnpin => 'Rimuovi rivale';

  @override
  String get rivalCardUnpinned => 'Rivale rimosso';

  @override
  String rivalCardTrophies(int you, int them) {
    return '$you vs $them coppe';
  }

  @override
  String get shareAction => 'Condividi';

  @override
  String get shareImage => 'Condividi immagine';

  @override
  String get shareLink => 'Condividi testo';

  @override
  String get copyLink => 'Copia link';

  @override
  String get linkCopied => 'Link copiato';

  @override
  String get shareCardGetApp => 'Gratis su Google Play';

  @override
  String get shareCardTrophies => 'Trofei';

  @override
  String get shareCardBest => 'Record';

  @override
  String get shareCardWarStars => 'Stelle guerra';

  @override
  String get shareCardLevel => 'Livello';

  @override
  String get shareCardAttackWins => 'Vittorie';

  @override
  String get shareCardDonations => 'Donate';

  @override
  String get shareCardMembers => 'Membri';

  @override
  String get shareCardPoints => 'Punti';

  @override
  String sharePlayerText(
      String name, String tag, String th, String trophies, String link) {
    return '$name ($tag) · TH$th · $trophies 🏆\nGuarda il profilo completo su CoC Analytics: $link';
  }

  @override
  String shareMemberText(String name, String tag, String th, String link) {
    return '$name ($tag) · TH$th\nGuarda il profilo completo su CoC Analytics: $link';
  }

  @override
  String shareClanText(String name, String tag, String members, String link) {
    return 'Clan $name ($tag) · $members/50 membri\nStatistiche, guerre e membri su CoC Analytics: $link';
  }

  @override
  String shareRecruitText(String name, String tag, String level, String members,
      String th, String trophies, String war, String link) {
    return '📣 $name ($tag) sta reclutando\n🏰 Livello $level · $members/50 membri\n✅ Requisiti: TH$th+ · $trophies 🏆\n⚔️ $war\nGuarda il clan e unisciti: $link';
  }

  @override
  String shareReportHeader(String clan) {
    return '📊 Report della stagione — $clan';
  }

  @override
  String shareReportTotals(String donations, String received, String trophies) {
    return 'Donate: $donations · Ricevute: $received · Trofei medi: $trophies';
  }

  @override
  String get shareReportTopDonors => '🏅 Migliori donatori:';

  @override
  String shareReportNoDonations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '💤 $count membri non hanno donato in questa stagione',
      one: '💤 1 membro non ha donato in questa stagione',
    );
    return '$_temp0';
  }

  @override
  String shareReportFooter(String link) {
    return 'Report creato con CoC Analytics: $link';
  }

  @override
  String shareWarReminderHeader(String opponent) {
    return '⚔️ Guerra contro $opponent';
  }

  @override
  String shareWarReminderTime(String time) {
    return '⏳ Termina tra $time';
  }

  @override
  String shareWarReminderPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mancano $count attacchi:',
      one: 'Manca 1 attacco:',
    );
    return '$_temp0';
  }

  @override
  String shareWarReminderLine(String name, String used, String total) {
    return '• $name ($used/$total)';
  }

  @override
  String get shareWarReminderAllDone =>
      '✅ Hanno attaccato tutti! Ottimo lavoro.';

  @override
  String shareWarReminderFooter(String link) {
    return 'Segui la guerra in diretta su CoC Analytics: $link';
  }

  @override
  String shareInviteText(String code, String link) {
    return 'Uso CoC Analytics per vedere le statistiche di giocatori e clan di Clash of Clans. Scaricala gratis con il mio link: $link\nCodice invito: $code';
  }

  @override
  String shareInviteClanText(String clan, String link) {
    return 'Nel clan $clan usiamo CoC Analytics per seguire guerre, donazioni e confrontare account. Scaricala gratis: $link';
  }

  @override
  String get sharedPlayerCompareWithMe => 'Confronta con me';

  @override
  String get menuInviteFriends => 'Invita amici';

  @override
  String get menuRateApp => 'Valuta l\'app';

  @override
  String get inviteTitle => 'Invita amici';

  @override
  String get inviteHeadline => 'Fai crescere la tua community';

  @override
  String get inviteBody =>
      'Condividi il tuo link. Ogni persona che crea un account con esso conta come tua recluta e ti fa salire di grado.';

  @override
  String get inviteYourCode => 'Il tuo codice invito';

  @override
  String get inviteShareButton => 'Condividi invito';

  @override
  String get inviteCopyCode => 'Copia codice';

  @override
  String get inviteCodeCopied => 'Codice copiato';

  @override
  String inviteRecruits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reclute',
      one: '1 recluta',
      zero: 'Ancora nessuna recluta',
    );
    return '$_temp0';
  }

  @override
  String inviteNextTier(int count, String tier) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mancano $count reclute per diventare $tier',
      one: 'Manca 1 recluta per diventare $tier',
    );
    return '$_temp0';
  }

  @override
  String get inviteMaxTier => 'Hai raggiunto il grado massimo!';

  @override
  String get inviteHowItWorks => 'Come funziona';

  @override
  String get inviteStep1 =>
      'Condividi il tuo link su WhatsApp, Discord o nella chat del clan.';

  @override
  String get inviteStep2 => 'Il tuo amico installa l\'app e crea l\'account.';

  @override
  String get inviteStep3 => 'Ottieni una recluta e sali di grado.';

  @override
  String get inviteHaveCode => 'Qualcuno ti ha invitato?';

  @override
  String get inviteEnterCode => 'Codice (6 caratteri)';

  @override
  String get inviteRedeemButton => 'Riscatta';

  @override
  String inviteRedeemed(String code) {
    return 'Ti sei unito con l\'invito $code';
  }

  @override
  String get inviteSuccess => 'Invito applicato! Grazie per esserti unito.';

  @override
  String get inviteErrorInvalid => 'Questo codice non esiste.';

  @override
  String get inviteErrorOwn => 'Non puoi usare il tuo codice.';

  @override
  String get inviteErrorAlready => 'Hai già riscattato un invito.';

  @override
  String get inviteErrorTooOld =>
      'Gli inviti si possono riscattare solo su account nuovi.';

  @override
  String get inviteErrorFailed => 'Impossibile riscattare. Riprova.';

  @override
  String get inviteLoadError =>
      'Impossibile caricare. Controlla la connessione.';

  @override
  String get recruiterTier0 => 'Nessun grado';

  @override
  String get recruiterTier1 => 'Recluta';

  @override
  String get recruiterTier2 => 'Sergente';

  @override
  String get recruiterTier3 => 'Capitano';

  @override
  String get recruiterTier4 => 'Generale';

  @override
  String get recruiterTier5 => 'Leggenda';

  @override
  String get clanHubTitle => 'Centro clan';

  @override
  String get clanHubOpen => 'Centro clan';

  @override
  String get clanHubAppUsersTitle => 'Il tuo clan nell\'app';

  @override
  String clanHubAppUsers(int count, int total) {
    return '$count membri su $total usano CoC Analytics';
  }

  @override
  String get clanHubAppUsersHint =>
      'Invita gli altri così tutti seguono guerre e donazioni.';

  @override
  String get clanHubNoneYet =>
      'Quasi nessuno del clan usa ancora l\'app. Sii il primo a invitare!';

  @override
  String get clanHubInviteClan => 'Invita il clan';

  @override
  String get clanHubWarSection => 'Guerra in corso';

  @override
  String clanHubWarVs(String opponent) {
    return 'Contro $opponent';
  }

  @override
  String clanHubWarPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mancano $count attacchi',
      one: 'Manca 1 attacco',
    );
    return '$_temp0';
  }

  @override
  String get clanHubWarAllDone => 'Hanno attaccato tutti!';

  @override
  String get clanHubWarNone => 'Il clan non è in guerra in questo momento.';

  @override
  String clanHubWarPreparation(String opponent) {
    return 'Giorno di preparazione contro $opponent.';
  }

  @override
  String get clanHubWarUnavailable =>
      'Impossibile vedere la guerra (il registro potrebbe essere privato).';

  @override
  String get clanHubShareReminder => 'Condividi promemoria';

  @override
  String get clanHubReportSection => 'Report della stagione';

  @override
  String get clanHubTotalDonations => 'Donate';

  @override
  String get clanHubTotalReceived => 'Ricevute';

  @override
  String get clanHubAvgTrophies => 'Trofei medi';

  @override
  String get clanHubTownHalls => 'Municipi';

  @override
  String get clanHubTopDonors => 'Migliori donatori';

  @override
  String get clanHubLowRatio => 'Ricevono molto più di quanto donano';

  @override
  String clanHubNoDonations(int count) {
    return 'Nessuna donazione in questa stagione ($count)';
  }

  @override
  String get clanHubSeasonNote =>
      'Le donazioni si azzerano ogni stagione; all\'inizio è normale vedere zeri.';

  @override
  String get clanHubShareReport => 'Condividi report';

  @override
  String get clanHubRecruitSection => 'Reclutamento';

  @override
  String get clanHubRecruitHint =>
      'Pubblica un annuncio pronto per Discord, Reddit o WhatsApp con i requisiti del clan.';

  @override
  String get clanHubShareRecruit => 'Condividi annuncio';

  @override
  String get warRoomRemind => 'Ricorda';
}
