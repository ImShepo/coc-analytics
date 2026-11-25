// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'CoC Analytics';

  @override
  String get language => 'Langue';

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
  String get navHome => 'Accueil';

  @override
  String get navProfile => 'Profil';

  @override
  String get navSettings => 'Paramètres';

  @override
  String get searchClanPlaceholder => 'Rechercher un clan';

  @override
  String get welcomeSignUpOrLogin => 'S\'inscrire ou Se connecter';

  @override
  String get welcomeGreeting => 'Bienvenue, ';

  @override
  String get loginTitle => 'Connexion';

  @override
  String get loginNoAccountPrompt => 'Vous n\'avez pas de compte ?';

  @override
  String get loginCreateAccountAction => 'Créez-en un maintenant !';

  @override
  String get signUpTitle => 'Inscription';

  @override
  String get signUpHasAccountPrompt => 'Vous avez déjà un compte ?';

  @override
  String get signUpLoginAction => 'Connectez-vous !';

  @override
  String get emailPlaceholder => 'E-mail';

  @override
  String get passwordPlaceholder => 'Mot de passe';

  @override
  String get namePlaceholder => 'Nom';

  @override
  String get signInButton => 'Se connecter';

  @override
  String get createAccountButton => 'Créer un compte';

  @override
  String get signingIn => 'Connexion…';

  @override
  String get signingUp => 'Création du compte…';

  @override
  String get authFieldsRequired => 'Veuillez remplir tous les champs.';

  @override
  String get signOutButton => 'Se déconnecter';

  @override
  String get signOutConfirmMessage => 'Voulez-vous vraiment vous déconnecter ?';

  @override
  String get accountMenuTooltip => 'Compte';

  @override
  String get unlinkPlayerButton => 'Délier le joueur';

  @override
  String get unlinkPlayerTitle => 'Délier le joueur';

  @override
  String get unlinkPlayerMessage =>
      'Le lien avec votre joueur Clash of Clans sera supprimé. Vous pourrez ensuite lier un autre tag.';

  @override
  String get cancel => 'Annuler';

  @override
  String get linkPlayerTitle => 'Liez votre joueur';

  @override
  String get linkPlayerSubtitle =>
      'Entrez votre tag de joueur Clash of Clans pour charger vos statistiques. Si vous ne jouez pas, vous pouvez continuer sans lier.';

  @override
  String get linkPlayerAltHelp =>
      'Vous n\'avez pas le jeu ? Cherchez votre clan, choisissez votre nom et vérifiez avec l\'API Token. Si vous ne jouez pas, vous pouvez continuer sans lier.';

  @override
  String get linkPlayerTagPlaceholder => 'Tag du joueur (#ABC123)';

  @override
  String get linkPlayerTagRequired => 'Entrez votre tag de joueur.';

  @override
  String get linkPlayerTagHelp =>
      'Dans Clash of Clans :\nOuvrez votre profil (icône du village), allez dans « Mon profil » et copiez le tag sous votre nom.';

  @override
  String get linkPlayerTokenPlaceholder => 'API Token';

  @override
  String get linkPlayerTokenRequired => 'Entrez l\'API Token du jeu.';

  @override
  String get linkPlayerTokenHelp =>
      'Dans Clash of Clans :\nAllez dans Réglages → Plus d\'options, trouvez la section « API Token » et touchez « SHOW » pour l\'afficher et le copier.';

  @override
  String get linkPlayerSeeGuide => 'Voir le guide';

  @override
  String get linkPlayerTokenInvalid =>
      'Cet API Token n\'est pas valide pour ce tag. Générez-en un nouveau dans le jeu et réessayez.';

  @override
  String get linkPlayerPickMemberFirst =>
      'Choisissez d\'abord votre joueur dans la liste.';

  @override
  String linkPlayerVerifySelected(String name, String tag) {
    return 'Vérifier $name ($tag)';
  }

  @override
  String get linkPlayerButton => 'Vérifier et lier';

  @override
  String get linkingPlayer => 'Vérification…';

  @override
  String get linkPlayerSkip => 'Continuer sans lier';

  @override
  String get guestHomeUnlinkedTag => 'Non lié';

  @override
  String get guestHomeLinkCta => 'Lier mon joueur';

  @override
  String get guestHomeStatsHint =>
      'Liez votre joueur pour voir vos statistiques.';

  @override
  String get guestHomeCompareHint =>
      'Liez votre joueur pour comparer avec d\'autres.';

  @override
  String get guestHomeClanHint => 'Liez votre joueur pour voir votre clan.';

  @override
  String get guestHomeCategoriesHint =>
      'Liez votre joueur pour voir troupes, héros et plus.';

  @override
  String get linkPlayerModeTag => 'Par tag';

  @override
  String get linkPlayerModeClan => 'Par clan';

  @override
  String get linkPlayerSearchClan => 'Rechercher un clan';

  @override
  String get linkPlayerClanQueryHint =>
      'Par nom : au moins 3 lettres. Par tag : incluez # (ex. #2GQYGPLOC).';

  @override
  String get linkPlayerPickClan => 'Choisissez votre clan';

  @override
  String linkPlayerClanCount(int count) {
    return '$count clans';
  }

  @override
  String linkPlayerMemberCount(int count) {
    return '$count joueurs';
  }

  @override
  String get linkPlayerPickMember => 'Choisissez votre joueur';

  @override
  String get linkPlayerLookupOnline => 'Chercher le tag en ligne';

  @override
  String get browseHomeTitle => 'Explorer';

  @override
  String get browseHomeSubtitle =>
      'Recherchez des clans ou consultez n\'importe quel joueur. Liez le vôtre quand vous voulez voir vos statistiques.';

  @override
  String get browseLookupPlayerTitle => 'Consulter un joueur';

  @override
  String get browseLookupPlayerButton => 'Voir le joueur';

  @override
  String get browseLinkPlayerCta => 'Lier mon joueur';

  @override
  String get termsAndConditions => 'Conditions générales d\'utilisation';

  @override
  String get googleSignIn => 'Se connecter avec Google';

  @override
  String get retry => 'Réessayer';

  @override
  String get dataRefreshing => 'Mise à jour des données…';

  @override
  String get dataUpdatedJustNow => 'Mis à jour à l\'instant';

  @override
  String dataUpdatedAgo(int minutes) {
    return 'Mis à jour il y a $minutes min';
  }

  @override
  String get dataRefreshFailed =>
      'Impossible d\'actualiser. Affichage des données enregistrées.';

  @override
  String get playerErrorForbiddenHint =>
      'Si vous voyez \"Forbidden\", mettez à jour COC_KEY dans le fichier .env avec une clé API valide de developer.clashofclans.com';

  @override
  String get apiErrorPlayerNotFound =>
      'Aucun joueur trouvé avec ce tag. Vérifiez qu\'il est correctement saisi.';

  @override
  String get apiErrorBadRequest =>
      'Requête invalide. Vérifiez le tag et réessayez.';

  @override
  String get apiErrorUnauthorized =>
      'Non autorisé. Vérifiez la configuration de l\'API.';

  @override
  String get apiErrorForbidden =>
      'Accès refusé. Vérifiez votre clé API dans le fichier .env.';

  @override
  String get apiErrorRateLimited =>
      'Trop de requêtes. Attendez un moment et réessayez.';

  @override
  String get apiErrorServer =>
      'Le serveur est indisponible. Réessayez plus tard.';

  @override
  String get apiErrorNetwork => 'Erreur de connexion. Vérifiez votre internet.';

  @override
  String get apiErrorUnexpected =>
      'Une erreur inattendue s\'est produite. Réessayez.';

  @override
  String get yourStats => 'Vos Statistiques';

  @override
  String get seeAll => 'Tout voir';

  @override
  String get compare => 'Comparer';

  @override
  String get open => 'Ouvrir';

  @override
  String get yourClan => 'Votre Clan';

  @override
  String get seeMore => 'Voir plus';

  @override
  String get playerNotInClan => 'Ce joueur n\'est pas dans un clan.';

  @override
  String get categories => 'Catégories';

  @override
  String get categoryTroops => 'Troupes';

  @override
  String get categoryBuildings => 'Bâtiments';

  @override
  String get categoryHeroes => 'Héros';

  @override
  String get categorySpells => 'Sorts';

  @override
  String get categoryCollapseHint =>
      'Appuyez sur un en-tête pour réduire ou développer une section.';

  @override
  String get noTroopsRegistered => 'Aucune troupe enregistrée.';

  @override
  String get noSpellsRegistered => 'Aucun sort enregistré.';

  @override
  String get noBuildingsRegistered => 'Aucun bâtiment enregistré.';

  @override
  String get noHeroesOrEquipmentRegistered =>
      'Aucun héros ni équipement enregistré.';

  @override
  String get equipment => 'Équipement';

  @override
  String get superTroopActive => 'Super active';

  @override
  String get superTroopActiveBadge => 'SUPER';

  @override
  String get levelPerUnit => 'Niveau par unité';

  @override
  String get noUnitsToCompare => 'Aucune unité en commun à comparer.';

  @override
  String get troopsInProfile => 'troupes dans votre profil';

  @override
  String get buildingsInVillage => 'bâtiments dans votre village';

  @override
  String get heroesAndEquipment => 'héros et équipement';

  @override
  String get spellsInProfile => 'sorts dans votre profil';

  @override
  String get troopsAndUnits => 'Troupes et unités';

  @override
  String get troopsLoadError => 'Impossible de charger les troupes.';

  @override
  String get compareTitle => 'COMPARER';

  @override
  String get compareSelfError => 'Vous ne pouvez pas vous comparer à vous-même';

  @override
  String get compareRecentSearches => 'Recherches récentes';

  @override
  String get compareClearRecent => 'Effacer';

  @override
  String get compareNoRecentMatches =>
      'Aucune correspondance dans l\'historique';

  @override
  String get opponentDefaultName => 'Rival';

  @override
  String get versus => 'VS';

  @override
  String get compareTabSummary => 'Résumé';

  @override
  String get compareTabStats => 'Statistiques';

  @override
  String get compareTabAchievements => 'Succès';

  @override
  String get compareTabTroops => 'Troupes';

  @override
  String get opponentTagHint => 'Tag du rival (#ABC123)';

  @override
  String get search => 'Rechercher';

  @override
  String get compareEnterTagPrompt =>
      'Saisissez le tag du rival dans la barre de recherche ci-dessus.';

  @override
  String get clanMates => 'CAMARADES DE CLAN';

  @override
  String get compareNoClanHint =>
      'L\'API Supercell n\'expose pas la liste d\'amis du jeu. Sans clan, vous ne pouvez comparer que par tag.';

  @override
  String compareClanMatesHint(String clanName) {
    return 'L\'API n\'inclut pas les amis du jeu ; ici vous pouvez comparer avec les membres de $clanName.';
  }

  @override
  String clanMateSubtitle(String tag, int th, int trophies) {
    return '$tag · TH$th · $trophies trophées';
  }

  @override
  String get versusSeparator => ' vs ';

  @override
  String get pickOpponent => 'Choisissez un rival';

  @override
  String get comparePreviewSubtitle => 'TROUPES · STATISTIQUES · SUCCÈS';

  @override
  String get changeOpponent => 'Changer de rival';

  @override
  String get currentOpponent => 'Rival actuel';

  @override
  String get compareQuickSwitch => 'Clan du rival';

  @override
  String get statsTitle => 'STATISTIQUES';

  @override
  String get stats => 'Statistiques';

  @override
  String get warLog => 'Journal de guerre';

  @override
  String clanMembersCount(int count) {
    return 'Membres du clan ($count)';
  }

  @override
  String get levelTownHall => 'Niveau de l\'hôtel de ville';

  @override
  String get levelBuilderHall => 'Niveau de la base ouvrier';

  @override
  String get levelClanCapital => 'Capitale du clan';

  @override
  String get league => 'Ligue';

  @override
  String get contributions => 'Contributions';

  @override
  String levelLabel(int level) {
    return 'Nv. $level';
  }

  @override
  String get troopGroupElixir => 'Élixir';

  @override
  String get troopGroupDarkElixir => 'Élixir noir';

  @override
  String get troopGroupBuilderBase => 'Base ouvrier';

  @override
  String get troopGroupSiege => 'Machines de siège';

  @override
  String get troopGroupPets => 'Animaux';

  @override
  String get troopGroupOther => 'Autres troupes';

  @override
  String get spellGroupElixir => 'Élixir';

  @override
  String get spellGroupDarkElixir => 'Élixir noir';

  @override
  String get spellGroupOther => 'Autres sorts';

  @override
  String get buildingGroupMain => 'Principaux';

  @override
  String get buildingGroupDefense => 'Défenses';

  @override
  String get buildingGroupResource => 'Ressources';

  @override
  String get buildingGroupArmy => 'Armée';

  @override
  String get buildingGroupTraps => 'Pièges';

  @override
  String get buildingGroupBuilderBase => 'Base ouvrier';

  @override
  String get mainTownHall => 'Hôtel de ville principal';

  @override
  String get builderBaseSection => 'Base ouvrier';

  @override
  String get clanAndDonations => 'Clan et dons';

  @override
  String get legendLeague => 'Ligue légende';

  @override
  String get trophies => 'Trophées';

  @override
  String get warStars => 'Étoiles de guerre';

  @override
  String get attackWins => 'Victoires d\'attaque';

  @override
  String get defenseWins => 'Victoires de défense';

  @override
  String get warPreference => 'Préférence de guerre';

  @override
  String get donations => 'Dons';

  @override
  String get donationsReceived => 'Reçus';

  @override
  String get role => 'Rôle';

  @override
  String get clan => 'Clan';

  @override
  String get townHall => 'Hôtel de ville';

  @override
  String get experience => 'Expérience';

  @override
  String get bestRecord => 'Meilleur record';

  @override
  String get legendTrophies => 'Trophées légende';

  @override
  String get currentSeason => 'Saison actuelle';

  @override
  String get previousSeason => 'Saison précédente';

  @override
  String get bestSeason => 'Meilleure saison';

  @override
  String get playerLabels => 'Étiquettes';

  @override
  String get equippedEquipment => 'Équipement équipé';

  @override
  String get warResultWin => 'Victoire';

  @override
  String get warResultLose => 'Défaite';

  @override
  String get warResultTie => 'Nul';

  @override
  String get warLogEmpty => 'Aucune guerre récente dans le journal.';

  @override
  String get warLogLoadError => 'Impossible de charger le journal de guerre.';

  @override
  String get capitalRaidsEmpty => 'Aucun raid capitale récent.';

  @override
  String get capitalRaidsLoadError =>
      'Impossible de charger l\'historique des raids.';

  @override
  String get capitalRaidLoot => 'Butin total';

  @override
  String get capitalRaidRaids => 'Raids';

  @override
  String get capitalRaidAttacks => 'Attaques';

  @override
  String get capitalRaidDistricts => 'Districts ennemis';

  @override
  String get capitalRaidRanking => 'Classement du week-end';

  @override
  String capitalRaidMemberAttacks(int count) {
    return '$count attaques';
  }

  @override
  String get achievementsHomeVillage => 'Succès · Village';

  @override
  String get achievementsBuilderVillage => 'Succès · Ouvrier';

  @override
  String get noHomeAchievements => 'Aucun succès du village principal.';

  @override
  String get noBuilderAchievements => 'Aucun succès ouvrier.';

  @override
  String get homeVillageAchievements => 'Succès du village principal';

  @override
  String get builderVillageAchievements => 'Succès ouvrier';

  @override
  String get trophiesBB => 'Trophées BO';

  @override
  String get leagueBB => 'Ligue BO';

  @override
  String get clanContribution => 'Contribution au clan';

  @override
  String get donated => 'Donnés';

  @override
  String get received => 'Reçus';

  @override
  String get clanWarLeague => 'Ligue de guerre de clans';

  @override
  String get totalPoints => 'Points totaux';

  @override
  String get location => 'Emplacement';

  @override
  String get chatLanguage => 'Langue du chat';

  @override
  String get clanType => 'Type';

  @override
  String get familyFriendly => 'Adapté aux familles';

  @override
  String get familyFriendlyYes => 'Oui';

  @override
  String get familyFriendlyNo => 'Non';

  @override
  String get playerHouse => 'Maison du joueur';

  @override
  String get playerHouseEmpty => 'Aucune pièce de maison configurée.';

  @override
  String get houseTypeGround => 'Sol';

  @override
  String get houseTypeRoof => 'Toit';

  @override
  String get houseTypeWalls => 'Murs';

  @override
  String get houseTypeDecoration => 'Décoration';

  @override
  String get houseTypeFoot => 'Base';

  @override
  String get houseTypeUnknown => 'Pièce';

  @override
  String houseElementId(int id) {
    return 'ID $id';
  }

  @override
  String get requiredTrophies => 'Trophées requis';

  @override
  String get requiredTownHall => 'HDV requis';

  @override
  String get wins => 'Victoires';

  @override
  String get ties => 'Égalités';

  @override
  String get losses => 'Défaites';

  @override
  String get winStreak => 'Série';

  @override
  String get unitCategoryTroop => 'Troupe';

  @override
  String get unitCategoryHero => 'Héros';

  @override
  String get unitCategorySpell => 'Sort';

  @override
  String get unitCategoryEquipment => 'Équipement';

  @override
  String get unitCategoryBuilding => 'Bâtiment';

  @override
  String get locked => 'Verrouillé';

  @override
  String get maxLevel => 'Niveau max';

  @override
  String get currentLevel => 'Niveau actuel';

  @override
  String get globalMax => 'Max global';

  @override
  String get yourTownHall => 'Votre HDV';

  @override
  String get maxInVillage => 'Max dans votre village';

  @override
  String get unlockAt => 'Déblocage';

  @override
  String get totalLevels => 'Niveaux totaux';

  @override
  String get level => 'Niveau';

  @override
  String get maximum => 'Maximum';

  @override
  String get villageLabel => 'Village';

  @override
  String get health => 'Points de vie';

  @override
  String get housingSpace => 'Espace';

  @override
  String get compareCompleted => 'Terminés';

  @override
  String get starsEarned => 'Étoiles gagnées';

  @override
  String get yourProgress => 'Votre progrès';

  @override
  String get rival => 'Rival';

  @override
  String get you => 'Vous';

  @override
  String get unlocked => 'Débloquées';

  @override
  String headToHeadCount(int count) {
    return 'Face à face ($count)';
  }

  @override
  String get levelPerTroop => 'Niveau par troupe';

  @override
  String get noSharedTroops => 'Aucune troupe commune à comparer.';

  @override
  String get comparativeProfile => 'PROFIL COMPARATIF';

  @override
  String tiesCount(int count) {
    return '$count égalités';
  }

  @override
  String winsCount(int count) {
    return '$count victoires';
  }

  @override
  String get whereYouLead => 'OÙ VOUS MENEZ';

  @override
  String get whereTheyLead => 'OÙ IL MÈNE';

  @override
  String get noClearAdvantages =>
      'Pas d\'avantage clair dans cette comparaison.';

  @override
  String get compareGroupTownHall => 'HDV';

  @override
  String get compareGroupBuilder => 'Ouvrier';

  @override
  String get compareGroupClan => 'Clan';

  @override
  String get unitDetailStatus => 'Statut';

  @override
  String get unitDetailStats => 'Statistiques';

  @override
  String get unitDetailProgress => 'Progrès';

  @override
  String get unitDetailHighlights => 'Points clés';

  @override
  String get unitDetailDescription => 'Description';

  @override
  String get unitDetailContext => 'Contexte dans votre village';

  @override
  String get searchClanQueryHint => 'Nom ou tag avec # (ex. #2GQYGPLOC)';

  @override
  String get comparePlayersPromo => 'COMPARER LES JOUEURS';

  @override
  String get comparePlayersSubtitle =>
      'Statistiques, graphiques et succès face à face.';

  @override
  String get warPreferenceIn => 'En guerre';

  @override
  String get warPreferenceOut => 'Hors guerre';

  @override
  String townHallBanner(int level, String suffix) {
    return 'HDV $level$suffix';
  }

  @override
  String experienceLevelLine(int level) {
    return 'Niveau d\'expérience $level';
  }

  @override
  String warFrequencyLabel(String frequency) {
    return 'Fréquence de guerre : $frequency';
  }

  @override
  String get searchClansField => 'Rechercher des clans';

  @override
  String get searchClanNoResults => 'Aucun clan trouvé';

  @override
  String get rankInClan => 'CLASSEMENT DU CLAN';

  @override
  String clanPosition(int rank) {
    return 'Position #$rank';
  }

  @override
  String get noRankChange => 'Aucun changement';

  @override
  String get donationActivityNone => 'Aucune activité de dons cette saison.';

  @override
  String donationBalance(int donatePct, int receivePct) {
    return 'Solde $donatePct% dons · $receivePct% reçus';
  }

  @override
  String get compareStatsTitle => 'Comparer les statistiques';

  @override
  String get compareStatsSubtitle =>
      'Graphiques, succès et troupes face à face.';

  @override
  String get donationsShort => 'Don.';

  @override
  String get receivedShort => 'Reç.';

  @override
  String get completed => 'Terminé';

  @override
  String totalAvailable(int you, int them) {
    return 'Total disponible : $you vs $them';
  }

  @override
  String maximumVs(int you, int them) {
    return 'Maximum : $you vs $them';
  }

  @override
  String get warLogTabCapital => 'Capitale';

  @override
  String get warLogPrivateHint =>
      'L\'historique détaillé des guerres est privé dans ce clan.';

  @override
  String get warLeagueLabel => 'Ligue de guerre';

  @override
  String get warFrequencyShort => 'Fréquence';

  @override
  String get winStreakLabel => 'Série de victoires';

  @override
  String get totalWarsLabel => 'Total de guerres';

  @override
  String get winRateLabel => 'Taux de victoire';

  @override
  String get builderPointsLabel => 'Points ouvrier';

  @override
  String get requiredTrophiesLabel => 'Trophées requis';

  @override
  String get membersLabel => 'Membres';

  @override
  String get builderWarComingSoon =>
      'Détails des guerres ouvrier bientôt disponibles.';

  @override
  String get capitalPointsLabel => 'Points capitale';

  @override
  String get capitalLeagueLabel => 'Ligue capitale';

  @override
  String get capitalHallLevelLabel => 'Niveau du Capital Hall';

  @override
  String get capitalDistrictsLabel => 'Districts';

  @override
  String get clanLevelLabel => 'Niveau du clan';

  @override
  String get capitalRaidsComingSoon =>
      'Historique des raids capitale bientôt disponible.';

  @override
  String get warLogPrivateFooter =>
      'Les guerres individuelles ne sont pas visibles car le journal est privé.';

  @override
  String get unlockedStatus => 'Débloqué';

  @override
  String get availableInVillage => 'Disponible dans votre village';

  @override
  String get notYetAvailable => 'Pas encore disponible';

  @override
  String levelInProfile(int current, int max) {
    return 'Niveau $current sur $max dans votre profil.';
  }

  @override
  String canUpgradeToLevel(int hall, int max) {
    return 'Avec HDV $hall vous pouvez monter jusqu\'au niveau $max.';
  }

  @override
  String unlocksAtTownHall(int level) {
    return 'Se débloque avec HDV niveau $level.';
  }

  @override
  String categoryPrefix(String name) {
    return 'Catégorie : $name';
  }

  @override
  String get maxLevelReachedHeadline => 'Niveau maximum atteint';

  @override
  String get inProgressHeadline => 'En cours';

  @override
  String get notUnlockedHeadline => 'Non débloqué';

  @override
  String get allUpgradesCompleted =>
      'Vous avez terminé toutes les améliorations disponibles dans l\'API.';

  @override
  String levelsToMax(int remaining, int max) {
    return 'Il reste $remaining niveaux pour le maximum ($max).';
  }

  @override
  String get researchWhenUnlocked =>
      'Recherchez au laboratoire une fois cette unité débloquée.';

  @override
  String get damagePerSec => 'Dégâts/s';

  @override
  String get healPerSec => 'Soins/s';

  @override
  String nextUpgradeLab(int level) {
    return 'Prochaine amélioration : laboratoire nv. $level';
  }

  @override
  String estimatedCost(String cost) {
    return 'Coût estimé : $cost';
  }

  @override
  String resourceHighlight(String resource) {
    return 'Ressource : $resource';
  }

  @override
  String levelOfMaxShort(int current, int max) {
    return 'Niveau $current sur $max.';
  }

  @override
  String get unitNotUnlocked => 'Cette unité n\'est pas encore débloquée.';

  @override
  String availableAtCurrentTH(int level) {
    return 'Disponible avec votre HDV actuel (TH $level).';
  }

  @override
  String requiresTownHallLevel(int level) {
    return 'Requiert HDV niveau $level.';
  }

  @override
  String levelSlashMax(int current, int max) {
    return 'Niveau $current / $max';
  }

  @override
  String get maxLevelReachedMessage => 'Vous avez atteint le niveau maximum.';

  @override
  String levelsRemainingMessage(int count) {
    return 'Il reste $count niveaux à compléter.';
  }

  @override
  String upToLevel(int level) {
    return 'Jusqu\'au nv. $level';
  }

  @override
  String get available => 'Disponible';

  @override
  String requiresTownHallShort(int level) {
    return 'TH $level+';
  }

  @override
  String get villageHomeShort => 'Principal';

  @override
  String get warLogTabHome => 'HDV';

  @override
  String get warLogTabBuilder => 'Ouvrier';

  @override
  String get roleLeader => 'Chef';

  @override
  String get roleCoLeader => 'Co-chef';

  @override
  String get roleElder => 'Aîné';

  @override
  String get roleMember => 'Membre';

  @override
  String get unitDetailDetails => 'DÉTAILS';

  @override
  String townHallShort(int level) {
    return 'TH $level';
  }

  @override
  String get warNowTitle => 'Maintenant';

  @override
  String get warNowNotInWar => 'Aucune guerre en cours';

  @override
  String get warNowPrivate => 'Le journal de guerre de ce clan est privé.';

  @override
  String get warNowLoadError => 'Impossible de charger la guerre.';

  @override
  String get warNowPreparation => 'Préparation';

  @override
  String get warNowInWar => 'En guerre';

  @override
  String get warNowEnded => 'Guerre terminée';

  @override
  String warNowStartsIn(String time) {
    return 'Commence dans $time';
  }

  @override
  String warNowEndsIn(String time) {
    return 'Se termine dans $time';
  }

  @override
  String warNowAttacksLeft(int count) {
    return '$count attaques restantes';
  }

  @override
  String warNowYourRank(int rank, int total) {
    return 'Place $rank sur $total';
  }

  @override
  String warNowStarsLine(int stars, String destruction) {
    return '$stars étoiles · $destruction%';
  }

  @override
  String get warRoomTitle => 'Salle de guerre';

  @override
  String get warRoomYourAttacks => 'Tes attaques';

  @override
  String get warRoomNoAttacksYet => 'Tu n\'as pas encore attaqué';

  @override
  String warRoomAttackLine(int stars, String destruction) {
    return '$stars étoiles · $destruction%';
  }

  @override
  String get warRoomClanAttacks => 'Attaques du clan';

  @override
  String get warRoomRanking => 'Classement';

  @override
  String get warRoomYourPlace => 'Ta place';

  @override
  String warRoomAttacksUsed(int used, int total) {
    return '$used/$total attaques';
  }

  @override
  String get rivalCardTitle => 'Rival';

  @override
  String get rivalCardEmpty => 'Épingle un rival depuis Comparer';

  @override
  String get rivalPinLabel => 'Épingler';

  @override
  String get rivalUnpinLabel => 'Retirer';

  @override
  String get rivalCardPin => 'Épingler le rival';

  @override
  String get rivalCardPinned => 'Rival épinglé';

  @override
  String get rivalCardUnpin => 'Retirer le rival';

  @override
  String get rivalCardUnpinned => 'Rival retiré';

  @override
  String rivalCardTrophies(int you, int them) {
    return '$you vs $them trophées';
  }

  @override
  String get shareAction => 'Partager';

  @override
  String get shareImage => 'Partager l\'image';

  @override
  String get shareLink => 'Partager le texte';

  @override
  String get copyLink => 'Copier le lien';

  @override
  String get linkCopied => 'Lien copié';

  @override
  String get shareCardGetApp => 'Gratuit sur Google Play';

  @override
  String get shareCardTrophies => 'Trophées';

  @override
  String get shareCardBest => 'Record';

  @override
  String get shareCardWarStars => 'Étoiles guerre';

  @override
  String get shareCardLevel => 'Niveau';

  @override
  String get shareCardAttackWins => 'Victoires';

  @override
  String get shareCardDonations => 'Dons';

  @override
  String get shareCardMembers => 'Membres';

  @override
  String get shareCardPoints => 'Points';

  @override
  String sharePlayerText(
      String name, String tag, String th, String trophies, String link) {
    return '$name ($tag) · TH$th · $trophies 🏆\nVoir le profil complet sur CoC Analytics : $link';
  }

  @override
  String shareMemberText(String name, String tag, String th, String link) {
    return '$name ($tag) · TH$th\nVoir le profil complet sur CoC Analytics : $link';
  }

  @override
  String shareClanText(String name, String tag, String members, String link) {
    return 'Clan $name ($tag) · $members/50 membres\nStatistiques, guerres et membres sur CoC Analytics : $link';
  }

  @override
  String shareRecruitText(String name, String tag, String level, String members,
      String th, String trophies, String war, String link) {
    return '📣 $name ($tag) recrute\n🏰 Niveau $level · $members/50 membres\n✅ Conditions : TH$th+ · $trophies 🏆\n⚔️ $war\nDécouvrez le clan et rejoignez-nous : $link';
  }

  @override
  String shareReportHeader(String clan) {
    return '📊 Rapport de saison — $clan';
  }

  @override
  String shareReportTotals(String donations, String received, String trophies) {
    return 'Dons : $donations · Reçus : $received · Trophées moyens : $trophies';
  }

  @override
  String get shareReportTopDonors => '🏅 Meilleurs donateurs :';

  @override
  String shareReportNoDonations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '💤 $count membres n\'ont pas donné cette saison',
      one: '💤 1 membre n\'a pas donné cette saison',
    );
    return '$_temp0';
  }

  @override
  String shareReportFooter(String link) {
    return 'Rapport créé avec CoC Analytics : $link';
  }

  @override
  String shareWarReminderHeader(String opponent) {
    return '⚔️ Guerre contre $opponent';
  }

  @override
  String shareWarReminderTime(String time) {
    return '⏳ Se termine dans $time';
  }

  @override
  String shareWarReminderPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Il reste $count attaques :',
      one: 'Il reste 1 attaque :',
    );
    return '$_temp0';
  }

  @override
  String shareWarReminderLine(String name, String used, String total) {
    return '• $name ($used/$total)';
  }

  @override
  String get shareWarReminderAllDone =>
      '✅ Tout le monde a attaqué ! Beau travail.';

  @override
  String shareWarReminderFooter(String link) {
    return 'Suivez la guerre en direct sur CoC Analytics : $link';
  }

  @override
  String shareInviteText(String code, String link) {
    return 'J\'utilise CoC Analytics pour voir les stats des joueurs et des clans de Clash of Clans. Téléchargez-la gratuitement avec mon lien : $link\nCode d\'invitation : $code';
  }

  @override
  String shareInviteClanText(String clan, String link) {
    return 'Dans $clan, nous utilisons CoC Analytics pour suivre les guerres, les dons et comparer les comptes. Gratuit : $link';
  }

  @override
  String get sharedPlayerCompareWithMe => 'Comparer avec moi';

  @override
  String get menuInviteFriends => 'Inviter des amis';

  @override
  String get menuRateApp => 'Noter l\'app';

  @override
  String get inviteTitle => 'Inviter des amis';

  @override
  String get inviteHeadline => 'Faites grandir votre communauté';

  @override
  String get inviteBody =>
      'Partagez votre lien. Chaque personne qui crée un compte avec compte comme votre recrue et vous fait monter en grade.';

  @override
  String get inviteYourCode => 'Votre code d\'invitation';

  @override
  String get inviteShareButton => 'Partager l\'invitation';

  @override
  String get inviteCopyCode => 'Copier le code';

  @override
  String get inviteCodeCopied => 'Code copié';

  @override
  String inviteRecruits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recrues',
      one: '1 recrue',
      zero: 'Aucune recrue pour le moment',
    );
    return '$_temp0';
  }

  @override
  String inviteNextTier(int count, String tier) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count recrues pour devenir $tier',
      one: 'Encore 1 recrue pour devenir $tier',
    );
    return '$_temp0';
  }

  @override
  String get inviteMaxTier => 'Vous avez atteint le grade maximum !';

  @override
  String get inviteHowItWorks => 'Comment ça marche';

  @override
  String get inviteStep1 =>
      'Partagez votre lien sur WhatsApp, Discord ou le chat du clan.';

  @override
  String get inviteStep2 => 'Votre ami installe l\'app et crée son compte.';

  @override
  String get inviteStep3 => 'Vous gagnez une recrue et montez en grade.';

  @override
  String get inviteHaveCode => 'Quelqu\'un vous a invité ?';

  @override
  String get inviteEnterCode => 'Code (6 caractères)';

  @override
  String get inviteRedeemButton => 'Utiliser';

  @override
  String inviteRedeemed(String code) {
    return 'Vous avez rejoint avec l\'invitation $code';
  }

  @override
  String get inviteSuccess => 'Invitation appliquée ! Merci de nous rejoindre.';

  @override
  String get inviteErrorInvalid => 'Ce code n\'existe pas.';

  @override
  String get inviteErrorOwn => 'Vous ne pouvez pas utiliser votre propre code.';

  @override
  String get inviteErrorAlready => 'Vous avez déjà utilisé une invitation.';

  @override
  String get inviteErrorTooOld =>
      'Les invitations ne peuvent être utilisées que sur de nouveaux comptes.';

  @override
  String get inviteErrorFailed => 'Impossible d\'utiliser le code. Réessayez.';

  @override
  String get inviteLoadError =>
      'Chargement impossible. Vérifiez votre connexion.';

  @override
  String get recruiterTier0 => 'Sans grade';

  @override
  String get recruiterTier1 => 'Recrue';

  @override
  String get recruiterTier2 => 'Sergent';

  @override
  String get recruiterTier3 => 'Capitaine';

  @override
  String get recruiterTier4 => 'Général';

  @override
  String get recruiterTier5 => 'Légende';

  @override
  String get clanHubTitle => 'Centre du clan';

  @override
  String get clanHubOpen => 'Centre du clan';

  @override
  String get clanHubAppUsersTitle => 'Votre clan sur l\'app';

  @override
  String clanHubAppUsers(int count, int total) {
    return '$count membres sur $total utilisent CoC Analytics';
  }

  @override
  String get clanHubAppUsersHint =>
      'Invitez les autres pour que tout le monde suive les guerres et les dons.';

  @override
  String get clanHubNoneYet =>
      'Presque personne du clan n\'utilise encore l\'app. Soyez le premier à inviter !';

  @override
  String get clanHubInviteClan => 'Inviter le clan';

  @override
  String get clanHubWarSection => 'Guerre en cours';

  @override
  String clanHubWarVs(String opponent) {
    return 'Contre $opponent';
  }

  @override
  String clanHubWarPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Il reste $count attaques',
      one: 'Il reste 1 attaque',
    );
    return '$_temp0';
  }

  @override
  String get clanHubWarAllDone => 'Tout le monde a attaqué !';

  @override
  String get clanHubWarNone => 'Le clan n\'est pas en guerre en ce moment.';

  @override
  String clanHubWarPreparation(String opponent) {
    return 'Jour de préparation contre $opponent.';
  }

  @override
  String get clanHubWarUnavailable =>
      'Impossible de voir la guerre (le journal est peut-être privé).';

  @override
  String get clanHubShareReminder => 'Partager un rappel';

  @override
  String get clanHubReportSection => 'Rapport de saison';

  @override
  String get clanHubTotalDonations => 'Dons';

  @override
  String get clanHubTotalReceived => 'Reçus';

  @override
  String get clanHubAvgTrophies => 'Trophées moy.';

  @override
  String get clanHubTownHalls => 'Hôtels de ville';

  @override
  String get clanHubTopDonors => 'Meilleurs donateurs';

  @override
  String get clanHubLowRatio => 'Reçoivent bien plus qu\'ils ne donnent';

  @override
  String clanHubNoDonations(int count) {
    return 'Aucun don cette saison ($count)';
  }

  @override
  String get clanHubSeasonNote =>
      'Les dons sont remis à zéro chaque saison ; des zéros en début de saison sont normaux.';

  @override
  String get clanHubShareReport => 'Partager le rapport';

  @override
  String get clanHubRecruitSection => 'Recrutement';

  @override
  String get clanHubRecruitHint =>
      'Publiez une annonce prête pour Discord, Reddit ou WhatsApp avec les conditions du clan.';

  @override
  String get clanHubShareRecruit => 'Partager l\'annonce';

  @override
  String get warRoomRemind => 'Rappeler';
}
