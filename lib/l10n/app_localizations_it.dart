// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get ccForgeYourLegend => 'FORGIA LA TUA LEGGENDA';

  @override
  String get ccNameYourWarrior => '— DAI UN NOME AL TUO GUERRIERO —';

  @override
  String get ccDefaultHeroName => 'Il Custode';

  @override
  String get ccQuickStart => 'AVVIO RAPIDO';

  @override
  String get ccQuickStartHint => 'Entra subito con un eroe consigliato';

  @override
  String get ccChooseClassAndRace => 'SCEGLI CLASSE E RAZZA';

  @override
  String get ccChooseYourClass => 'SCEGLI LA TUA CLASSE';

  @override
  String get ccSelectYourPath => '— SCEGLI IL TUO CAMMINO —';

  @override
  String get ccChooseRace => 'SCEGLI LA RAZZA';

  @override
  String get ccSelectAClass => 'SELEZIONA UNA CLASSE';

  @override
  String get ccRecommendedForBeginners => '★ CONSIGLIATA PER PRINCIPIANTI';

  @override
  String get ccComplexity => 'COMPLESSITÀ';

  @override
  String get ccChooseYourRace => 'SCEGLI LA TUA RAZZA';

  @override
  String get ccHeritageDefinesYou => '— IL TUO RETAGGIO TI DEFINISCE —';

  @override
  String get ccBeginYourJourney => 'INIZIA IL TUO VIAGGIO';

  @override
  String get ccSelectARace => 'SELEZIONA UNA RAZZA';

  @override
  String get ccNameNotAllowed =>
      'Scegli un nome diverso — quello non è consentito.';

  @override
  String get csSelectCharacter => '— SELEZIONA PERSONAGGIO —';

  @override
  String get csNewCharacter => 'NUOVO PERSONAGGIO';

  @override
  String get csSwipeToDelete =>
      'Scorri un personaggio a sinistra per eliminarlo';

  @override
  String csDeleteTitle(String name) {
    return 'Eliminare \"$name\"?';
  }

  @override
  String get csDeleteBody =>
      'Sei sicuro? Una volta eliminato non può essere recuperato.';

  @override
  String get csCancel => 'ANNULLA';

  @override
  String get csDelete => 'ELIMINA';

  @override
  String get csLockedSlot => 'SLOT BLOCCATO';

  @override
  String get navHero => 'EROE';

  @override
  String get navPlay => 'GIOCA';

  @override
  String get navInventory => 'INVENTARIO';

  @override
  String get navShop => 'NEGOZIO';

  @override
  String get navGuild => 'GILDA';

  @override
  String get modeCampaign => 'CAMPAGNA';

  @override
  String get modeDungeon => 'DUNGEON';

  @override
  String get modeBossRush => 'BOSS RUSH';

  @override
  String get modeTowerAscension => 'ASCESA ALLA TORRE';

  @override
  String get modeGauntlet => 'GAUNTLET';

  @override
  String get modePvp => 'PVP';

  @override
  String get modeChallenges => 'SFIDE';

  @override
  String get modeEvents => 'EVENTI';

  @override
  String get modeExpedition => 'SPEDIZIONE';

  @override
  String get modeDaily => 'GIORNALIERE';

  @override
  String get modeBounties => 'TAGLIE';

  @override
  String get modeQuests => 'MISSIONI';

  @override
  String get badgeNew => 'NUOVO';

  @override
  String get lootLog => 'REGISTRO BOTTINO';

  @override
  String get noLootYet => 'Ancora nessun bottino — va\' a combattere qualcosa!';

  @override
  String get welcomeBack => 'Bentornato!';

  @override
  String awayFor(String time) {
    return 'Sei stato via per $time.';
  }

  @override
  String awayForCapped(int hours) {
    return 'Sei stato via per più di $hours h — mostriamo le ricompense passive massime.';
  }

  @override
  String rewardGold(String amount) {
    return '+$amount oro';
  }

  @override
  String rewardXp(String amount) {
    return '+$amount XP';
  }

  @override
  String rewardShards(String amount) {
    return '+$amount frammenti';
  }

  @override
  String expeditionsReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spedizioni pronte!',
      one: '$count spedizione pronta!',
    );
    return '$_temp0';
  }

  @override
  String get comebackBonus => 'Bonus di ritorno:';

  @override
  String get idleIncomeCollected =>
      'Guadagno passivo raccolto mentre riposavi.';

  @override
  String get claim => 'RISCUOTI';

  @override
  String get milestone => 'TRAGUARDO';

  @override
  String get welcomeBackCaps => 'BENTORNATO!';

  @override
  String get missedYou =>
      'Ci sei mancato! Ecco un bonus\nper il tuo tempo lontano:';

  @override
  String get newSystemUnlocked => 'NUOVO SISTEMA SBLOCCATO';

  @override
  String get gotIt => 'CAPITO';

  @override
  String get welcomeFightTitle => 'Combatti!';

  @override
  String get welcomeFightBody =>
      'Vai alla scheda GIOCA e tocca una carta fase in CAMPAGNA per iniziare la tua prima battaglia. Continua ad attaccare finché il nemico non cade!';

  @override
  String get welcomeIdleTitle => 'Guadagna oro passivo';

  @override
  String get welcomeIdleBody =>
      'Il tuo eroe guadagna oro automaticamente ogni minuto, anche quando non combatti. Guarda la barra dell\'oro riempirsi nella scheda EROE.';

  @override
  String get welcomeStrongerTitle => 'Diventa più forte';

  @override
  String get welcomeStrongerBody =>
      'Spendi oro in POTENZIAMENTI per aumentare le statistiche. Apri PASSIVE per bonus permanenti e ABILITÀ per potenti capacità di combattimento.';

  @override
  String get welcomeExploreTitle => 'Esplora';

  @override
  String get welcomeExploreBody =>
      'La CAMPAGNA avanza attraverso 100 fasi create a mano. L\'ASCESA ALLA TORRE ti permette di accumulare frammenti all\'infinito. Il DUNGEON è un giro roguelite con drop di oggetti e combattimenti coi boss. Altre modalità si sbloccano man mano che avanzi.';

  @override
  String get navBack => 'INDIETRO';

  @override
  String get navNext => 'AVANTI';

  @override
  String get startPlaying => 'INIZIA A GIOCARE';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get settingsLanguageSystem => 'Predefinita di sistema';

  @override
  String get commonCancel => 'Annulla';

  @override
  String get commonContinue => 'CONTINUA';

  @override
  String heroFalls(String name) {
    return '$name CADE';
  }

  @override
  String get battleGrowStronger => 'Diventa più forte prima di riprovare.';

  @override
  String get battleBackToHero => 'TORNA ALL\'EROE';

  @override
  String get defeatEndlessTitle => 'MODALITÀ ENDLESS';

  @override
  String get defeatEndlessHint => 'Accumula XP e oro al tuo ritmo';

  @override
  String get defeatDungeonHint => 'Guadagna frammenti e oggetti';

  @override
  String get defeatGauntletHint => 'Guadagna echi per i potenziamenti';

  @override
  String get defeatDailyTitle => 'SFIDE GIORNALIERE';

  @override
  String get defeatDailyHint => 'Riscuoti ricompense per i progressi';

  @override
  String battleTierUnlocked(int tier) {
    return 'LIVELLO $tier SBLOCCATO';
  }

  @override
  String get battleCampaignCleared => 'CAMPAGNA COMPLETATA';

  @override
  String battleTierUnlockedBody(int tier) {
    return 'L\'Omega è caduto. La campagna riparte al Livello $tier — nemici più tosti e bottino migliore.\n\nIl tuo livello, Paragon, equipaggiamento e valute vengono tutti trasferiti. Nulla si azzera.';
  }

  @override
  String get battleCampaignClearedBody =>
      'L\'Omega è caduto al livello più alto. Hai raggiunto la vetta — continua ad accumulare bottino e Punti Paragon.';

  @override
  String get battleSwitchTiersHint =>
      'Cambia livello in qualsiasi momento dall\'intestazione della Campagna.';

  @override
  String get battleRetreat => 'Ritirata';

  @override
  String get battleLastFightSummary => 'Riepilogo ultimo combattimento';

  @override
  String get battleResume => 'Riprendi';

  @override
  String get battlePause => 'Pausa';

  @override
  String get battleAutoCampaignLocked =>
      'Auto-Campagna — Boost Velocità / Pass Premium';

  @override
  String get battleAutoCampaignOn => 'Auto-Campagna: ON';

  @override
  String get battleAutoCampaignOff => 'Auto-Campagna: OFF';

  @override
  String get battleNoFightYet => 'Nessun combattimento ancora concluso.';

  @override
  String get battleAutoCampaignPerk =>
      'L\'Auto-Campagna è un vantaggio del Boost Velocità / Pass Premium.';

  @override
  String get battleNoActiveBattle => 'NESSUNA BATTAGLIA ATTIVA';

  @override
  String get battleVictory => 'VITTORIA!';

  @override
  String get battleBossDefeated => 'BOSS SCONFITTO';

  @override
  String get battleNewContentUnlocked => 'NUOVI CONTENUTI SBLOCCATI';

  @override
  String get battleClassQuestlineUnlocked =>
      'CATENA DI MISSIONI DI CLASSE SBLOCCATA';

  @override
  String battleClassQuestlineBody(String className) {
    return 'Il cammino del $className inizia. Completa 5 missioni per sbloccare la tua Abilità Suprema.';
  }

  @override
  String battleRewardGold(String amount) {
    return '+$amount ORO';
  }

  @override
  String battleRewardXp(String amount) {
    return '+$amount XP';
  }

  @override
  String battleRewardShards(String amount) {
    return '+$amount FRAMMENTI';
  }

  @override
  String battleAbilityUnlocked(String name) {
    return 'ABILITÀ SBLOCCATA: $name';
  }

  @override
  String get battleAddedToBag => 'Aggiunto alla Borsa';

  @override
  String get battleFight => 'COMBATTI  (−1 ⚡)';

  @override
  String get battleSpeedBoostTitle => 'Boost Velocità 2×';

  @override
  String battleSpeedBoostBody(int cost, int have) {
    return 'Sbloccare la velocità di combattimento 2× per 7 giorni?\n\nCosto: $cost ZCoin\nI tuoi ZCoin: $have';
  }

  @override
  String get battlePurchase => 'Acquista';

  @override
  String get battleNotEnoughZcoins => 'ZCoin insufficienti!';

  @override
  String get battleArtifactFound => 'ARTEFATTO TROVATO!';

  @override
  String battleRoundsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count round rimanenti',
      one: '$count round rimanente',
    );
    return '$_temp0';
  }

  @override
  String get commonOk => 'OK';

  @override
  String get campaignDifficultyTier => 'LIVELLO DI DIFFICOLTÀ';

  @override
  String get campaignDifficultyTierTooltip => 'Livello di Difficoltà';

  @override
  String get campaignTierSelectorBody =>
      'Livelli più alti = nemici più tosti E bottino migliore (rarità, set, artefatti). Scendere mantiene tutto il tuo potere permanente — scala solo ciò che affronti e ciò che cade.';

  @override
  String get campaignTierNormal => 'LIVELLO 0 — Normale';

  @override
  String campaignTierN(int tier) {
    return 'LIVELLO $tier';
  }

  @override
  String get campaignTierBaseDesc =>
      'Nemici base · bottino base · nessun Magic Find';

  @override
  String campaignTierScaledDesc(int hp, int atk) {
    return 'Nemici +$hp% PV · +$atk% ATK';
  }

  @override
  String campaignTierMagicFind(int mf) {
    return '✦ +$mf% Magic Find (maggiore rarità, set e artefatti)';
  }

  @override
  String get campaignLeaderboardTooltip => 'Classifica della Campagna';

  @override
  String get campaignTutorial =>
      'La campagna avanza fase dopo fase. Sconfiggi ogni boss per sbloccare il successivo. Supera il boss finale per sbloccare il prossimo Livello di Difficoltà — la campagna riparte più dura con bottino migliore, e il tuo potere viene trasferito.';

  @override
  String campaignEnergyRecharge(String time) {
    return '+1 tra $time';
  }

  @override
  String campaignEnergyRefill(int amount, int left) {
    return 'Ricarica +$amount  ($left gratis rimaste)';
  }

  @override
  String get campaignBuy => 'Compra ';

  @override
  String get campaignEnergyEmptyTutorial =>
      'Energia esaurita! ⚡ Si ricarica di 1 ogni 5 min. Tocca il pulsante +10 sopra per 3 ricariche gratuite al giorno. Oppure compra +20 energia per 💎 50 ZCoin.';

  @override
  String get campaignStageMap => 'MAPPA FASI  •  tocca un nodo ✓ per rigiocare';

  @override
  String get campaignNoEnergyRefill =>
      'Niente energia! Aspetta che si ricarichi.';

  @override
  String campaignSimulateStage(int stage) {
    return '⚡ Simula Fase $stage';
  }

  @override
  String campaignEnergyAvailable(int count) {
    return 'Energia disponibile: $count';
  }

  @override
  String get campaignSimInfo =>
      'Le battaglie si svolgono all\'istante. Il bottino va dritto nella tua borsa.';

  @override
  String campaignSimAll(int count) {
    return 'TUTTE ($count)';
  }

  @override
  String campaignSimResultTitle(int stage, int count) {
    return 'Fase $stage — $count× Simulata';
  }

  @override
  String get campaignSimGold => '💰 Oro';

  @override
  String get campaignSimXp => '✦ XP';

  @override
  String campaignItemsDropped(int count) {
    return 'Oggetti ottenuti ($count):';
  }

  @override
  String get campaignNoItemsDropped =>
      'Nessun oggetto ottenuto in questo giro.';

  @override
  String get campaignNotEnoughEnergy => 'Energia insufficiente!';

  @override
  String get campaignMapFight => '⚔  COMBATTI (−1 ⚡)';

  @override
  String get campaignSimRequiresPremium =>
      'Richiede l\'abbonamento Pass Premium';

  @override
  String get campaignBossEncounter => 'INCONTRO COL BOSS';

  @override
  String get campaignDismiss => '[ chiudi ]';

  @override
  String campaignPerfectStages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fasi perfette',
      one: '$count fase perfetta',
    );
    return '$_temp0';
  }

  @override
  String campaignNextMilestone(int next) {
    return '• prossimo traguardo a $next (+mythril +Z-Coin)';
  }

  @override
  String get campaignAllMilestones => '• tutti i traguardi completati!';

  @override
  String get hubWhatsNew => 'Novità';

  @override
  String get hubLootLog => 'Registro Bottino';

  @override
  String get hubSettings => 'Impostazioni';

  @override
  String get hubChange => 'CAMBIA';

  @override
  String get hubHeroMenu => 'Menu eroe';

  @override
  String get hubJoinDiscord => 'Unisciti al nostro Discord';

  @override
  String get hubVisitReddit => 'Visita r/zeta_idle';

  @override
  String hubCouldNotOpen(String url) {
    return 'Impossibile aprire $url';
  }

  @override
  String get hubLocked => 'Bloccato';

  @override
  String get hubGroupCharacter => 'PERSONAGGIO';

  @override
  String get hubGroupProgression => 'PROGRESSIONE';

  @override
  String get hubGroupCollection => 'COLLEZIONE';

  @override
  String get hubGroupRecords => 'RECORD';

  @override
  String get hubBlurbCharacter => 'La tua build e il tuo potere';

  @override
  String get hubBlurbProgression => 'Sistemi di fine gioco';

  @override
  String get hubBlurbCollection => 'Alleati e compendio';

  @override
  String get hubBlurbRecords => 'Obiettivi e dettagli';

  @override
  String get hubSheet => 'SCHEDA';

  @override
  String get hubScores => 'PUNTEGGI';

  @override
  String get hubAbilities => 'ABILITÀ';

  @override
  String get hubPassives => 'PASSIVE';

  @override
  String get hubSpecialize => 'SPECIALIZZA';

  @override
  String get hubParagon => 'PARAGON';

  @override
  String get hubUpgrades => 'POTENZIAMENTI';

  @override
  String get hubAscend => 'ASCENDI';

  @override
  String get hubMastery => 'MAESTRIA';

  @override
  String get hubPets => 'ANIMALI';

  @override
  String get hubMercs => 'MERCENARI';

  @override
  String get hubBestiary => 'BESTIARIO';

  @override
  String get hubCodex => 'CODICE';

  @override
  String get hubArmory => 'ARMERIA';

  @override
  String get hubAchievements => 'OBIETTIVI';

  @override
  String get hubBonuses => 'BONUS';

  @override
  String get auShards => 'frammenti';

  @override
  String get auRespecTitle => 'Riassegnare le Abilità?';

  @override
  String auRespecBody(int cost) {
    return 'Azzera tutti i gradi delle abilità e le scelte dei traguardi.\nTutti i frammenti spesi saranno rimborsati.\n\nCosto: $cost ZCoin';
  }

  @override
  String auRespecConfirm(int cost) {
    return 'RIASSEGNA ($cost ZC)';
  }

  @override
  String get auRespec => 'RIASSEGNA';

  @override
  String get auTutorial =>
      'Hai guadagnato Frammenti ◆ — spendili qui per sbloccare e potenziare le abilità di classe che si attivano automaticamente in ogni battaglia.';

  @override
  String get auIntro =>
      'Spendi frammenti per potenziare le tue abilità. Traguardi ai gradi 5, 10 e 15. Sali di livello dopo il grado 15 — ogni livello si sblocca con il tuo Livello di Difficoltà.';

  @override
  String get auTitle => 'POTENZIAMENTO ABILITÀ';

  @override
  String get auMaxTier => 'LIVELLO MAX  ✦';

  @override
  String auTierLockedLabel(int tier, int req) {
    return 'LIVELLO $tier  —  Richiede Livello di Difficoltà $req';
  }

  @override
  String get auAscension => 'ASCENSIONE';

  @override
  String auTierUnlocked(int cap) {
    return 'Livello $cap sbloccato';
  }

  @override
  String auAscFullyAscended(int pct) {
    return 'Completamente asceso  ·  +$pct% potenza abilità';
  }

  @override
  String auAscTierLocked(int cur, int next) {
    return '+$cur% potenza  ·  Sblocca il Livello di Difficoltà $next (rinascita) per ascendere ancora';
  }

  @override
  String auAscUpgrade(int cur, int next, int cost) {
    return '+$cur%  →  +$next% potenza  ·  costa $cost ✦ Paragon';
  }

  @override
  String auAscYouHave(int have) {
    return '  (ne hai $have)';
  }

  @override
  String get auMax => 'MAX';

  @override
  String get auLocked => 'BLOCCATO';

  @override
  String auAscendBtn(int cost) {
    return 'ASCENDI  $cost ✦';
  }

  @override
  String get auUltimate => 'SUPREMA';

  @override
  String auUnlocksLv(int lv) {
    return 'SBLOCCA AL LV $lv';
  }

  @override
  String get auFinishQuestline =>
      '🔒 Completa la catena di missioni di classe per sbloccare';

  @override
  String auReachLevel(int lv, int cur) {
    return 'Raggiungi il Livello $lv  (tu: Lv $cur)';
  }

  @override
  String auCompleteQuests(String className, int claimed) {
    return 'Completa tutte le 5 missioni di classe del $className  ($claimed / 5)';
  }

  @override
  String get auTrackQuests =>
      'Tieni traccia delle missioni nella scheda Missioni.';

  @override
  String get auChoose => 'SCEGLI';

  @override
  String get setTitle => 'IMPOSTAZIONI';

  @override
  String get setSave => 'SALVA';

  @override
  String get setLoad => 'CARICA';

  @override
  String get setReset => 'AZZERA';

  @override
  String get setOpen => 'APRI';

  @override
  String get setView => 'VEDI';

  @override
  String get setEmail => 'EMAIL';

  @override
  String get setConfirm => 'CONFERMA';

  @override
  String get setSecAccount => 'ACCOUNT';

  @override
  String get setSecPromo => 'CODICE PROMO';

  @override
  String get setSecAudio => 'AUDIO';

  @override
  String get setSecHaptics => 'VIBRAZIONE';

  @override
  String get setSecNotifications => 'NOTIFICHE';

  @override
  String get setSecDisplay => 'SCHERMO';

  @override
  String get setSecStats => 'STATISTICHE';

  @override
  String get setSecAutoLoot => 'AUTO-RACCOLTA';

  @override
  String get setSecBattle => 'BATTAGLIA';

  @override
  String get setSecDailyReset => 'RESET GIORNALIERO';

  @override
  String get setSecSave => 'SALVATAGGIO';

  @override
  String get setSecDanger => 'ZONA PERICOLOSA';

  @override
  String get setSecHelp => 'AIUTO';

  @override
  String get setSecAbout => 'INFO';

  @override
  String get setManage => 'GESTISCI';

  @override
  String get setSignIn => 'ACCEDI';

  @override
  String get setHeroName => 'Nome Eroe';

  @override
  String setRename(int cost) {
    return 'RINOMINA ($cost 🪙)';
  }

  @override
  String get setPromoHint => 'Hai un codice? Riscattalo qui per ricompense.';

  @override
  String get setRedeem => 'RISCATTA';

  @override
  String get setSoundEffects => 'Effetti Sonori';

  @override
  String get setBackgroundMusic => 'Musica di Sottofondo';

  @override
  String get setVolume => 'Volume';

  @override
  String get setVibration => 'Vibrazione';

  @override
  String get setReminders => 'Promemoria';

  @override
  String get setDamageNumbers => 'Numeri di Danno';

  @override
  String get setReducedParticles => 'Particelle Ridotte';

  @override
  String get setTotalPlaytime => 'Tempo di Gioco Totale';

  @override
  String get setAutoSalvage => 'Auto-Smantellamento';

  @override
  String get setAutoEquip => 'Auto-Equipaggia Potenziamenti';

  @override
  String get setAutoEquipSub =>
      'Equipaggia automaticamente gli oggetti migliori dell\'equipaggiamento attuale';

  @override
  String get setBattleSpeed => 'Velocità di Combattimento';

  @override
  String get setAutoCampaign => 'Auto-Campagna';

  @override
  String get setResetTime => 'Orario di Reset';

  @override
  String get setCloudSave => 'Salvataggio Cloud';

  @override
  String get setCloudSaveSub => 'Sincronizza i tuoi progressi sul cloud';

  @override
  String get setCloudSaveComplete => 'Salvataggio cloud completato.';

  @override
  String get setLoadCloud => 'Carica dal Cloud';

  @override
  String get setLoadCloudSub =>
      'Sovrascrivi il salvataggio locale con i dati del cloud';

  @override
  String get setResetProgress => 'Azzera Progressi';

  @override
  String get setResetProgressSub =>
      'Elimina tutti i dati di salvataggio di questo slot. Irreversibile.';

  @override
  String get setKnowledgeBase => 'Base di Conoscenza';

  @override
  String get setKnowledgeBaseSub => 'Parole chiave, sistemi e valute spiegati';

  @override
  String get setTagline => 'Un oscuro RPG idle medievale.';

  @override
  String get setAboutHero => 'Eroe';

  @override
  String get setAboutClass => 'Classe';

  @override
  String get setAboutLevel => 'Livello';

  @override
  String get setAboutPrestige => 'Prestigio';

  @override
  String get setAboutAchievements => 'Obiettivi';

  @override
  String get setAboutDeveloper => 'Sviluppatore';

  @override
  String get setAboutContact => 'Contatto';

  @override
  String get setPrivacy => 'Informativa sulla Privacy';

  @override
  String get setPrivacySub => 'Come gestiamo i tuoi dati';

  @override
  String get setReportBug => 'Segnala un Bug / Feedback';

  @override
  String get setReportBugSub =>
      'Scrivici — le info sul dispositivo vengono aggiunte automaticamente';

  @override
  String get setReplayTips => 'Rivedi i Suggerimenti';

  @override
  String get setReplayTipsSub => 'Mostra di nuovo i suggerimenti del tutorial';

  @override
  String get setTipsReset =>
      'Suggerimenti del tutorial azzerati — riappariranno man mano che esplori.';

  @override
  String get setRenameHeroTitle => 'RINOMINA EROE';

  @override
  String get setHeroNameHint => 'Inserisci un nome per l\'eroe';

  @override
  String setRenameCost(int cost, int have) {
    return 'Costo: $cost 🪙   (ne hai $have)';
  }

  @override
  String setRenameNotEnough(int cost) {
    return 'ZCoin insufficienti — rinominare costa $cost 🪙.';
  }

  @override
  String get setNoEmailApp =>
      'Nessuna app email trovata. Contattaci a razorintegrations@gmail.com';

  @override
  String get setDailyResetTitle => 'Orario di Reset Giornaliero';

  @override
  String get setDailyResetHint =>
      'Scegli l\'ora in cui si azzerano i limiti giornalieri.';

  @override
  String get setDailyResetWarning =>
      'Attenzione: puoi modificarlo solo una volta all\'anno.';

  @override
  String get setLoadCloudTitle => 'Caricare dal Cloud?';

  @override
  String get setLoadCloudBody =>
      'Questo sovrascriverà il tuo salvataggio locale con i dati del cloud. I progressi locali non ancora sincronizzati andranno persi.';

  @override
  String get setResetAllTitle => 'Azzerare tutti i progressi?';

  @override
  String get setResetAllBody =>
      'Tutti i progressi, l\'oro, gli oggetti, i livelli di prestigio e gli obiettivi saranno eliminati definitivamente. L\'operazione non può essere annullata.';

  @override
  String get setNewHeroName => 'Nuovo nome eroe:';

  @override
  String get setGoogleAccount => 'Account Google';

  @override
  String get setSignInGoogle => 'Accedi con Google';

  @override
  String get setSignedIn => 'Connesso';

  @override
  String get setSyncSaves => 'Sincronizza i salvataggi tra dispositivi';

  @override
  String get setEnterCode => 'INSERISCI CODICE';

  @override
  String get setOff => 'Off';

  @override
  String get setOffCaps => 'OFF';

  @override
  String get setHidden => 'Nascosto';

  @override
  String get setVibrationOn =>
      'Vibra su critici, aumenti di livello, vittorie e ricompense';

  @override
  String get setRemindersOn =>
      'Ricevi promemoria \"torna a giocare\" mentre sei via';

  @override
  String get setDamageOn => 'Numeri fluttuanti mostrati in battaglia';

  @override
  String get setParticlesOn => 'Meno effetti di sfondo (prestazioni migliori)';

  @override
  String get setParticlesOff => 'Effetti completi';

  @override
  String get setSalvageOff =>
      'Tocca per attivare l\'auto-smantellamento dei drop';

  @override
  String setSalvageOn(String tier) {
    return 'Smantella automaticamente $tier e inferiori';
  }

  @override
  String get setAutoCampaignOnSub =>
      'Combatti automaticamente le battaglie della campagna in sottofondo';

  @override
  String get setAutoCampaignLockedSub =>
      '🔒 Solo per abbonati Boost Velocità / Pass Premium';

  @override
  String setResetTimeOn(String time) {
    return 'I limiti giornalieri si azzerano alle $time. Tocca per cambiare (una volta all\'anno).';
  }

  @override
  String setResetTimeLocked(String time) {
    return 'Si azzera alle $time · Già modificato quest\'anno.';
  }

  @override
  String get guildTitle => 'GILDA';

  @override
  String get guildJoinTitle => 'UNISCITI A UNA GILDA';

  @override
  String get guildJoinBlurb =>
      'Le gilde offrono bonus passivi, una sfida boss settimanale e un negozio di gilda con ricompense esclusive.';

  @override
  String get guildCreate => 'CREA GILDA';

  @override
  String get guildPublic => 'GILDE PUBBLICHE';

  @override
  String get guildNoGuilds =>
      'Nessuna gilda trovata. Sii il primo a crearne una!';

  @override
  String get guildCreateTitle => 'Crea Gilda';

  @override
  String get guildNameLabel => 'Nome Gilda';

  @override
  String get guildDescLabel => 'Descrizione (facoltativa)';

  @override
  String get guildCreateBtn => 'CREA';

  @override
  String get guildTabInfo => 'INFO';

  @override
  String get guildTabCastle => 'CASTELLO';

  @override
  String get guildTabBoss => 'BOSS';

  @override
  String get guildTabWar => 'GUERRA';

  @override
  String get guildTabChat => 'CHAT';

  @override
  String get guildTabShop => 'NEGOZIO';

  @override
  String guildCastleTier(int tier) {
    return 'CASTELLO — LIVELLO $tier / 10';
  }

  @override
  String guildProgressTier(int tier) {
    return 'Progresso al Livello $tier';
  }

  @override
  String guildCpProgress(int cp, int cap) {
    return '$cp / $cap PC';
  }

  @override
  String guildNext(String headline) {
    return 'Prossimo: $headline';
  }

  @override
  String get guildCitadelComplete =>
      'Cittadella completata — il castello è stato interamente costruito!';

  @override
  String get guildContributeGold => 'CONTRIBUISCI ORO';

  @override
  String guildContributeInfo(String rate, int cap) {
    return 'Converti l\'oro in Punti Costruzione (PC). Tasso: $rate oro = 1 PC. Puoi aggiungere fino a $cap PC al giorno.';
  }

  @override
  String get guildActiveBenefits => 'BENEFICI ATTIVI DEL CASTELLO';

  @override
  String get guildContributeHint =>
      'Contribuisci per innalzare il castello e sbloccare benefici.';

  @override
  String guildCastleAdvanced(int tier) {
    return '🏰 Il castello è avanzato al Livello $tier!';
  }

  @override
  String get guildCapReached =>
      'Limite giornaliero di costruzione raggiunto — torna domani!';

  @override
  String guildLevelMembers(int lvl, int m, int max) {
    return 'Livello $lvl  •  $m/$max membri';
  }

  @override
  String guildBonusGold(int pct) {
    return '+$pct% Oro';
  }

  @override
  String guildBonusXp(int pct) {
    return '+$pct% XP';
  }

  @override
  String guildBonusIdle(int pct) {
    return '+$pct% Passivo';
  }

  @override
  String guildXpProgress(int xp, int max) {
    return '$xp/$max XP';
  }

  @override
  String get guildDonate1000 => 'DONA 1000 ORO';

  @override
  String get guildDonateReward => '→ XP Gilda + 🪙';

  @override
  String get guildPerks => 'VANTAGGI';

  @override
  String guildLockedPerk(int lvl, String name, String desc) {
    return '🔒 Lv$lvl: $name — $desc';
  }

  @override
  String get guildMembers => 'MEMBRI';

  @override
  String guildMemberLine(int lvl, String cls, String role, int d) {
    return 'Lv$lvl $cls  •  $role  •  donati: ${d}o';
  }

  @override
  String get guildLeave => 'LASCIA LA GILDA';

  @override
  String get guildNoBoss => 'Nessun boss questa settimana.';

  @override
  String get guildWeeklyBoss => '☠ BOSS DI GILDA SETTIMANALE';

  @override
  String guildBossHp(int hp, int max) {
    return '$hp / $max PV';
  }

  @override
  String get guildDefeated => '✓ SCONFITTO';

  @override
  String guildBossRewardMsg(Object rank, Object gc, Object gold) {
    return '🏆 Boss della scorsa settimana: Rango #$rank — +$gc Monete Gilda, +$gold oro';
  }

  @override
  String get guildClaimBossReward =>
      '🏆 RISCUOTI LA RICOMPENSA BOSS DELLA SCORSA SETTIMANA';

  @override
  String guildAttempts(int rem, int max) {
    return 'Tentativi: $rem / $max';
  }

  @override
  String get guildNoAttempts => 'NESSUN TENTATIVO RIMASTO';

  @override
  String get guildChallengeBoss => '⚔ SFIDA IL BOSS';

  @override
  String get guildDamageRanking => 'CLASSIFICA DANNI';

  @override
  String guildDmg(int dmg) {
    return '$dmg danni';
  }

  @override
  String get guildWarStandings => 'CLASSIFICA DI GUERRA';

  @override
  String guildWarRecord(int w, int l) {
    return 'Il tuo record: ${w}V–${l}S';
  }

  @override
  String get guildWeeklyWar => 'Guerra di Gilda Settimanale';

  @override
  String get guildWarBlurb =>
      'Arruolati durante la Preparazione (lun–mar). Mer–ven, usa gli Attacchi di Guerra per combattere i campioni rivali e guadagnare punti per la tua gilda. Sab–dom, riscuoti le ricompense di rango.';

  @override
  String get guildEnlistedBattle =>
      '⚔ Arruolato! Usa ora i tuoi Attacchi di Guerra.';

  @override
  String get guildEnlistedPrep => '⚔ Arruolato! Torna mer–ven per combattere.';

  @override
  String get guildEnlist => 'ARRUOLA LA TUA GILDA';

  @override
  String get guildWarEndedWait =>
      'GUERRA FINITA — ATTENDI LA PROSSIMA SETTIMANA';

  @override
  String guildScoreYou(String name) {
    return '$name (tu)';
  }

  @override
  String get guildLeads => '🏆 La tua gilda è in testa!';

  @override
  String get guildBehind => '⚠ La tua gilda è indietro — combatti!';

  @override
  String guildFightForGuild(int c, int max) {
    return '⚔ COMBATTI PER LA GILDA  ($c/$max)';
  }

  @override
  String get guildNoWarAttacks => 'NESSUN ATTACCO DI GUERRA RIMASTO OGGI';

  @override
  String get guildWarRefresh =>
      'Gli Attacchi di Guerra si rinnovano ogni giorno durante la fase di Battaglia.';

  @override
  String get guildWarVictory => '🏆 Vittoria!';

  @override
  String get guildWarOver => 'Guerra finita.';

  @override
  String guildWarRewardMsg(String result, Object gc, Object gold) {
    return '$result +$gc Monete Gilda, +$gold oro';
  }

  @override
  String get guildRewardsClaimed => 'RICOMPENSE RISCOSSE';

  @override
  String get guildClaimWarRewards => 'RISCUOTI RICOMPENSE DI GUERRA';

  @override
  String get guildWarBattleSoon =>
      'La battaglia inizia mercoledì — torna a combattere!';

  @override
  String get guildCoinsLabel => 'Monete Gilda';

  @override
  String guildListLine(int lvl, int m, int max) {
    return 'Lv$lvl  •  $m/$max membri';
  }

  @override
  String get guildJoin => 'UNISCITI';

  @override
  String get guildFull => 'PIENA';

  @override
  String get guildBossTitle => 'BOSS DI GILDA';

  @override
  String get guildBossWin => '✦ BOSS SCONFITTO!';

  @override
  String get guildBossLose => '💀 CADUTO';

  @override
  String guildTotalDamage(int d) {
    return 'Danno totale inflitto: $d';
  }

  @override
  String get guildReturn => 'TORNA ALLA GILDA';

  @override
  String guildCpAmount(int cp) {
    return '+$cp PC';
  }

  @override
  String guildGoldCost(String gold) {
    return '${gold}o';
  }

  @override
  String get forgeSalvageTooltip =>
      'Distruggi oggetti per recuperare Frammenti (◆).\n• Comune → 3 ◆\n• Raro → 8 ◆\n• Epico → 20 ◆\n• Leggendario → 60 ◆\n• Set → 100 ◆';

  @override
  String get forgeUpgradeTooltip =>
      'Potenzia un oggetto da +0 a +10.\nOgni livello aumenta tutte le statistiche dell\'8%.\nA +5 e +10 l\'oggetto ottiene un prefisso di titolo.\nCosta Oro + Frammenti per livello.';

  @override
  String get forgeTitle => 'FUCINA';

  @override
  String get forgeSalvage => 'SMANTELLA';

  @override
  String get forgeUpgrade => 'POTENZIA';

  @override
  String get forgeSlot => 'SLOT';

  @override
  String get forgeFrom => 'DA  ';

  @override
  String forgeForged(String name, String label) {
    return 'Forgiato: $name ($label)!';
  }

  @override
  String get forgeSalvageRates => 'TASSI DI SMANTELLAMENTO';

  @override
  String forgeSalvageBtn(int n, int s) {
    return 'SMANTELLA  $n  (+$s ◆)';
  }

  @override
  String get forgeBagEmpty => 'La tua borsa è vuota.';

  @override
  String forgeBag(int n) {
    return 'BORSA  ($n oggetti)';
  }

  @override
  String forgeSalvaged(int earned) {
    return 'Smantellato: +$earned ◆';
  }

  @override
  String forgeTimesN(int n) {
    return ' ×$n';
  }

  @override
  String get forgeTimesRandom => '  ×1 (casuale)';

  @override
  String get forgeMasterForger => 'Mastro Fabbro';

  @override
  String get forgeSelected => 'SELEZIONATO';

  @override
  String forgeSelectedCount(int selected, int needed) {
    return '$selected / $needed';
  }

  @override
  String get forgeArcaneDust => 'POLVERE ARCANA';

  @override
  String get forgeGemType => 'TIPO DI GEMMA';

  @override
  String forgeGemWeaponDesc(Object pct, String type) {
    return '⚔ Arma: +$pct% danno $type';
  }

  @override
  String forgeGemArmorDesc(Object pct, String type) {
    return '🛡 Armatura: +$pct% resistenza $type';
  }

  @override
  String get forgeTier => 'LIVELLO';

  @override
  String forgeGemBagFull(int n, int max) {
    return 'BORSA GEMME PIENA ($n/$max)';
  }

  @override
  String forgeNeedMore(int n) {
    return 'SERVONO $n IN PIÙ 💠';
  }

  @override
  String forgeCraft(int cost) {
    return '✦  CREA  $cost 💠';
  }

  @override
  String forgePreviewWeapon(String effect) {
    return '⚔ Arma: $effect';
  }

  @override
  String forgePreviewArmor(String effect) {
    return '🛡 Armatura: $effect';
  }

  @override
  String forgeToCraft(int cost) {
    return '$cost 💠 per creare';
  }

  @override
  String forgeGemBag(int n, int max) {
    return 'BORSA GEMME  ($n/$max)';
  }

  @override
  String get forgeTapGem => 'Tocca una gemma per incastonarla in un oggetto';

  @override
  String get forgeNoGems => 'Nessuna gemma creata ancora. Creane una sopra!';

  @override
  String get forgeHowGems => 'COME FUNZIONANO LE GEMME';

  @override
  String get forgeGemsInfo =>
      '• Ogni gemma ha un duplice scopo — la STESSA gemma dà DANNO elementale in un\'arma, o RESISTENZA elementale in armatura / gioielli.\n• I frammenti di gemma cadono dalle uccisioni in combattimento (25% di probabilità) e dai boss.\n• Ogni oggetto può contenere 1 gemma nel suo incastro.\n• Incastona le gemme da questa borsa, o dalla schermata Inventario.\n• Sostituire o rimuovere una gemma distrugge quella vecchia.';

  @override
  String get forgeNoItemsSocket => 'Nessun oggetto in cui incastonare.';

  @override
  String forgeSocketGem(String name) {
    return 'Incastona $name';
  }

  @override
  String get forgeChooseItem =>
      'Scegli un oggetto in cui incastonare questa gemma.';

  @override
  String get forgeReplaceGem => 'Sostituire la Gemma?';

  @override
  String forgeReplaceBody(String old, String gnew) {
    return '$old sarà distrutta e sostituita con $gnew. L\'operazione non può essere annullata.';
  }

  @override
  String get forgeReplace => 'SOSTITUISCI';

  @override
  String get forgeUpgradeInfo =>
      'Potenzia gli oggetti da +0 a +10. Ogni livello aumenta tutte le statistiche dell\'8%.\nA +5 l\'oggetto ottiene il prefisso Raffinato.\nA +10 diventa Capolavoro.';

  @override
  String get forgeBalance => 'Saldo: ';

  @override
  String get forgeNoUpgradeItems =>
      'Nessun oggetto disponibile per il potenziamento.\nTutti gli oggetti sono a +10 o la borsa è vuota.';

  @override
  String get forgeSelectItem => 'SELEZIONA OGGETTO';

  @override
  String get forgeAllStats => 'Tutte le statistiche +8%';

  @override
  String get forgeWeaponDmgSuffix => '  •  Danno arma +8%';

  @override
  String get forgeRefinedPrefix => '🏷 Ottiene il prefisso \"Raffinato\" a +5!';

  @override
  String get forgeMasterworkPrefix =>
      '🏷 Ottiene il prefisso \"Capolavoro\" a +10!';

  @override
  String forgeUpgradeTo(int tier) {
    return 'POTENZIA A +$tier';
  }

  @override
  String get dngTitle => 'IL DUNGEON';

  @override
  String dngTitleRun(int tier, int floor) {
    return 'L$tier  P.$floor  —  IL DUNGEON';
  }

  @override
  String get dngFlee => 'Fuggi dal dungeon';

  @override
  String get dngAutoOn => 'Auto Giro: ON — tocca per il controllo manuale';

  @override
  String get dngAutoOff =>
      'Auto Giro: OFF — tocca per completamento automatico';

  @override
  String get dngAutoPremium => 'Auto Giro (si sblocca alla Fase 5)';

  @override
  String get dngPushOnTip =>
      'Spinta Abissale: ON — batti il Signore del Dungeon per scendere più in profondità';

  @override
  String get dngPushOffTip =>
      'Spinta Abissale: OFF — il giro termina al piano completato';

  @override
  String get dngPushOnMsg =>
      'Spinta Abissale ON — supera il Signore del Dungeon per scendere nei piani dell\'abisso sempre più intensi (Mythril più ricco + probabilità uniche). Fuggi in qualsiasi momento per mettere al sicuro il progresso.';

  @override
  String get dngPushOffMsg =>
      'Spinta Abissale OFF — il giro termina quando superi il Signore del Dungeon.';

  @override
  String get dngLeaderboard => 'Classifica del Dungeon';

  @override
  String get dngAutoPremiumMsg =>
      'L\'Auto Giro si sblocca alla Fase 5 della campagna.';

  @override
  String get dngTutorial =>
      'Scegli una di due porte a ogni piano. I nemici uccisi lasciano Ossa — spendile dal Mercante Ambulante per bonus che durano tutto il giro. Il bottino è subito tuo, anche se il tuo eroe cade.';

  @override
  String get dngWhatToExpect => 'COSA ASPETTARSI';

  @override
  String get dngExpCombat => 'Combattimento — combatti per l\'oro';

  @override
  String get dngExpElite =>
      'Elite — nemico più tosto, drop di oggetto garantito';

  @override
  String get dngExpAmbush =>
      'Imboscata — il nemico colpisce per primo, molto oro';

  @override
  String get dngExpRest => 'Luogo di Riposo — recupera il 20% dei PV';

  @override
  String get dngExpTreasure => 'Tesoro — ottieni oro e frammenti';

  @override
  String get dngExpShrine =>
      'Altare — scegli una benedizione per tutto il giro';

  @override
  String get dngExpChest =>
      'Scrigno Chiuso — spendi frammenti per un oggetto raro';

  @override
  String get dngExpTrap => 'Trappola — danno inevitabile';

  @override
  String get dngExpBoss =>
      'Boss (ogni 5 piani) — alto rischio, alta ricompensa';

  @override
  String get dngBonesHint =>
      'I nemici uccisi lasciano Ossa — spendile dal Mercante Ambulante.';

  @override
  String get dngExpectedLoot => 'BOTTINO ATTESO';

  @override
  String get dngLootGold => 'Oro';

  @override
  String get dngLootGoldDetail =>
      'Da combattimenti, stanze del tesoro e rifornimenti di riposo';

  @override
  String get dngLootShards => 'Frammenti';

  @override
  String get dngLootShardsDetail => 'Stanze del tesoro e scrigni lungo il giro';

  @override
  String get dngLootItems => 'Oggetti';

  @override
  String dngLootItemsDetail(String tier) {
    return 'Livello oggetti alla tua profondità: $tier  (elite e boss ne lasciano di migliori)';
  }

  @override
  String get dngLootMythril => 'Mythril';

  @override
  String dngLootMythrilDetail(int a, int b) {
    return '~$a al piano 5  •  ~$b al piano 10';
  }

  @override
  String dngYourBest(int f, int m) {
    return 'Il tuo meglio: piano $f  •  ~$m mythril';
  }

  @override
  String get dngNoRecord => 'Ancora nessun record';

  @override
  String dngDeepestFloor(int f) {
    return 'Piano più profondo: $f';
  }

  @override
  String dngDailyAttempts(int r, int max) {
    return 'Tentativi giornalieri: $r / $max';
  }

  @override
  String dngEnterTier(int tier) {
    return 'ENTRA  LIVELLO $tier';
  }

  @override
  String get dngNoAttempts => 'NESSUN TENTATIVO RIMASTO';

  @override
  String dngBuyExtra(int cost) {
    return '$cost ZCoin — Compra 1 tentativo extra';
  }

  @override
  String get dngBossFloor => '☠ PIANO DEL BOSS';

  @override
  String dngBossIn(int n) {
    return '☠ Boss tra $n';
  }

  @override
  String get dngChoosePath => 'SCEGLI IL TUO CAMMINO';

  @override
  String get dngNextBoss => '☠ PROSSIMO PIANO: BOSS';

  @override
  String get dngMystery => 'MISTERO';

  @override
  String get dngGoblin => '💰 GOBLIN DEL TESORO';

  @override
  String get dngEnter => 'ENTRA';

  @override
  String get dngMystery1 => 'Una porta senza segni.';

  @override
  String get dngMystery2 => 'Fortuna o pericolo?';

  @override
  String dngGoblinHp(Object hp) {
    return '$hp PV  •  fugge dopo 5 round';
  }

  @override
  String get dngGoblinReward => '6× oro se lo uccidi in tempo!';

  @override
  String get dngGuaranteedDrop => 'Drop di oggetto garantito';

  @override
  String get dngStrikesFirst => 'Colpisce per primo — molto oro';

  @override
  String get dngDoorBlessing => 'Una benedizione...';

  @override
  String get dngDoorCurse => 'o una maledizione?';

  @override
  String get dngMakeCamp => 'Accampati';

  @override
  String get dngRecoverHp => 'Recupera PV';

  @override
  String get dngRareInside => 'Oggetto raro all\'interno';

  @override
  String dngShardsToOpen(Object n) {
    return '$n frammenti per aprire';
  }

  @override
  String dngPlusGold(Object g) {
    return '+$g oro';
  }

  @override
  String dngPlusShards(Object s) {
    return '+$s frammenti';
  }

  @override
  String dngMinusHp(Object d) {
    return '-$d PV';
  }

  @override
  String dngEnemyStats(Object hp, Object atk) {
    return '$hp PV  •  $atk ATK';
  }

  @override
  String get dngEnemy => 'Nemico';

  @override
  String get dngSpeedNeeds =>
      'Una velocità maggiore richiede il Boost Velocità / Pass Premium.';

  @override
  String get dngTreasureFound => 'Tesoro Trovato!';

  @override
  String get dngCursed => '✸ MALEDETTO!';

  @override
  String get dngBlessed => '✧ BENEDETTO!';

  @override
  String get dngDarkToll => 'L\'oscurità riscuote il suo pedaggio...';

  @override
  String get dngAncientPower => 'Un potere antico ti pervade.';

  @override
  String get dngLightShadow => 'Luce e ombra si legano al tuo destino.';

  @override
  String get dngShrineCorrupted => 'Altare Corrotto';

  @override
  String get dngShrineBlessed => 'Altare Benedetto';

  @override
  String get dngShrineAncient => 'Altare Antico';

  @override
  String get dngShrineCorruptedFlavor =>
      'Energie oscure pulsano e si contorcono. Una maledizione è certa — ma attende il potere.';

  @override
  String get dngShrineBlessedFlavor =>
      'Una calda luce divina emana da questo luogo. Una benedizione è garantita.';

  @override
  String get dngShrineTwinFlavor =>
      'Due forze si agitano all\'interno — riceverai sia una benedizione sia una maledizione.';

  @override
  String get dngShrineNormalFlavor =>
      'Un misterioso altare pulsa di energia sconosciuta.\nEntra per ricevere una benedizione... o una maledizione.\nNon saprai quale finché non sarà troppo tardi.';

  @override
  String get dngAcceptCurse => 'ACCETTA LA MALEDIZIONE';

  @override
  String get dngReceiveBlessing => 'RICEVI LA BENEDIZIONE';

  @override
  String get dngEnterTwin => 'ENTRA  (2 EFFETTI)';

  @override
  String get dngEnterShrine => 'ENTRA NELL\'ALTARE';

  @override
  String dngActiveEffects(int n) {
    return 'Effetti attivi: $n';
  }

  @override
  String get dngSkip => 'SALTA';

  @override
  String dngGuaranteeBless(int c) {
    return '✧  GARANTISCI BENEDIZIONE  ($c ◆)';
  }

  @override
  String dngTrapDamage(int dmg, int pct) {
    return 'Subirai $dmg danni ($pct% dei PV max).';
  }

  @override
  String get dngLockedChest => 'Scrigno Chiuso';

  @override
  String get dngChestContains => 'Contiene un oggetto raro o epico.';

  @override
  String dngCostShards(Object cost) {
    return '$cost frammenti';
  }

  @override
  String dngHave(int n) {
    return '(ne hai $n)';
  }

  @override
  String dngCostZcoins(int cost) {
    return '$cost ZCoin';
  }

  @override
  String get dngMerchantQuote =>
      '\"Ossa in cambio di gingilli, viandante. Più ossa, merce più pregiata.\"';

  @override
  String dngBones(int n) {
    return '🦴  $n Ossa';
  }

  @override
  String dngBoneCost(int c) {
    return '$c 🦴';
  }

  @override
  String get dngClaimRelic => '☠ BOSS UCCISO — RISCUOTI UNA RELIQUIA';

  @override
  String get dngSkipDescend => 'SALTA — SCENDI';

  @override
  String get dngReturn => 'TORNA';

  @override
  String dngDescendTo(int n) {
    return 'SCENDI AL PIANO $n';
  }

  @override
  String get dngFallen => '☠ Caduto';

  @override
  String get dngGotAway => '💰 È scappato!';

  @override
  String get dngVictory => '✓ Vittoria';

  @override
  String dngAmbushHit(int n) {
    return 'L\'imboscata ha inflitto $n prima del combattimento.';
  }

  @override
  String dngItemToBag(String name, String label) {
    return '✦ $name ($label) → Borsa';
  }

  @override
  String get dngRested => '⊕ Riposato';

  @override
  String get dngTreasureCollected => '✦ Tesoro raccolto';

  @override
  String get dngBlessingReceived => '✧ Benedizione ricevuta';

  @override
  String get dngSlainTrap => '☠ Ucciso dalla trappola';

  @override
  String get dngTrapSurvived => '✸ Trappola superata';

  @override
  String get dngChestOpened => '◆ Scrigno aperto';

  @override
  String get dngLootAdded =>
      'Il tuo bottino è già stato aggiunto al tuo account.';

  @override
  String dngLordFallen(int z, int g) {
    return 'Il Signore del Dungeon è caduto!\n+5 mythril  •  +$z Z-Coin  •  +$g oro  •  oggetto bonus';
  }

  @override
  String dngTierN(int t) {
    return 'LIVELLO $t';
  }

  @override
  String get dngFloor => 'PIANO';

  @override
  String get dngRooms => 'STANZE';

  @override
  String get dngBosses => 'BOSS';

  @override
  String get dngGold => 'ORO';

  @override
  String get dngShards => 'FRAMMENTI';

  @override
  String dngTierCleared(int t) {
    return '✓ Livello $t completato — AUTO sbloccato!';
  }

  @override
  String get dngNewRecord => '★ Nuovo record!';

  @override
  String get dngAllLootAdded =>
      'Tutto il bottino è stato aggiunto al tuo account.';

  @override
  String get dngYouFallen => 'SEI CADUTO';

  @override
  String get dngCleared => 'DUNGEON COMPLETATO!';

  @override
  String get dngRunEnded => 'GIRO TERMINATO';

  @override
  String get dngAutoLocked => '🔒 AUTO';

  @override
  String get dngStop => '◉ STOP';

  @override
  String get dngAuto => '✦ AUTO';

  @override
  String get dngRunAgain => 'RIGIOCA';

  @override
  String get dngReturnHall => 'TORNA ALLA SALA';

  @override
  String get auraEquipped => 'EQUIPAGGIATO';

  @override
  String get auraOn => 'ON';

  @override
  String auraCost(int n) {
    return 'Costo: $n zcoin';
  }

  @override
  String auraUnlockTitle(String name) {
    return 'Sbloccare $name?';
  }

  @override
  String get auraAllAuras => 'TUTTE LE AURE';

  @override
  String get auraAllSkins => 'TUTTE LE SKIN';

  @override
  String get auraAllPets => 'TUTTI GLI ANIMALI';

  @override
  String get auraRemoveAura => 'Rimuovi aura';

  @override
  String get auraRemoveSkin => 'Rimuovi skin';

  @override
  String get auraDismissPet => 'Congeda animale';

  @override
  String get auraBattleCompanion => 'COMPAGNO DI BATTAGLIA';

  @override
  String get auraWaystones => 'PIETRE GUIDA';

  @override
  String get auraAttackEffects => 'EFFETTI D\'ATTACCO';

  @override
  String get auraCharSlots => 'SLOT PERSONAGGIO';

  @override
  String get auraCompanionNote =>
      'Un solo compagno può essere attivo alla volta. Ognuno concede un piccolo bonus passivo.';

  @override
  String get auraBeforeAfter => 'Prima / Dopo';

  @override
  String get auraAllSlots => 'Tutti i 12 slot sbloccati.';

  @override
  String auraAdoptTitle(String name) {
    return 'Adottare $name?';
  }

  @override
  String auraPetBonus(String label) {
    return '✦ $label';
  }

  @override
  String get auraMaxEvolution => '★★ EVOLUZIONE MAX';

  @override
  String auraOwned(Object count) {
    return 'Posseduti: $count';
  }

  @override
  String auraWaystoneDesc(Object h, String m) {
    return '$h h  ·  $m× guadagno passivo';
  }

  @override
  String auraHitEvery(String text) {
    return '\"$text\" a ogni colpo';
  }

  @override
  String auraSlotN(Object n) {
    return 'Slot $n';
  }

  @override
  String get auraAddSlot =>
      'Aggiungi un altro slot di salvataggio personaggio.';

  @override
  String get auraUnlock => 'SBLOCCA';

  @override
  String get auraAdopt => 'ADOTTA';

  @override
  String get auraBuy => 'COMPRA';

  @override
  String get auraEvolve => 'EVOLVI';

  @override
  String get auraEquip => 'EQUIPAGGIA';

  @override
  String get auraActive => 'ATTIVO';

  @override
  String get auraSendOut => 'MANDA IN CAMPO';

  @override
  String get auraStackAuras =>
      'I bonus di ogni aura che POSSIEDI si cumulano automaticamente — le mantieni tutte. Equipaggiane una solo per scegliere quale bagliore mostrare.';

  @override
  String get auraStackSkins =>
      'I bonus di ogni skin che POSSIEDI si cumulano automaticamente — le mantieni tutte. Equipaggiane una solo per scegliere quale aspetto indossare.';

  @override
  String get armTabUniques => 'UNICI';

  @override
  String get armTabMythic => 'MITICI';

  @override
  String get armTabSets => 'OGGETTI SET';

  @override
  String get armTabArtifacts => 'ARTEFATTI';

  @override
  String get armNoLegendaries => 'Nessun leggendario per questa classe.';

  @override
  String armClassUniques(int count) {
    return '$count Unici di Classe';
  }

  @override
  String get armOwned => 'POSSEDUTO';

  @override
  String armSlotReqLevel(String slot, int lvl) {
    return '$slot  •  Liv. Richiesto $lvl';
  }

  @override
  String get armStats => 'STATISTICHE';

  @override
  String get armAbilityEnh => 'POTENZIAMENTO ABILITÀ';

  @override
  String armAbilityDamage(String x) {
    return '• Danno abilità ×$x';
  }

  @override
  String armAbilityDuration(Object n) {
    return '• +$n round di durata';
  }

  @override
  String armAbilityCooldown(String v) {
    return '• $v round di ricarica';
  }

  @override
  String armOnCast(String desc) {
    return '• Al lancio: $desc';
  }

  @override
  String get armHowToFind => 'COME TROVARLO';

  @override
  String get armDropCampaign => 'Boss della campagna';

  @override
  String get armDropTower => 'Boss dell\'Ascesa alla Torre';

  @override
  String get armDropBossRush => 'Giri di Boss Rush';

  @override
  String get armDropGauntlet => 'Completamento Gauntlet';

  @override
  String get armRate2 => '2% per uccisione boss';

  @override
  String get armRate03 => '0,3% per uccisione boss';

  @override
  String get armRateRare => 'Drop bonus raro';

  @override
  String get armDropsClassSpecific =>
      'I drop sono specifici per classe — possono cadere solo oggetti per la tua classe.';

  @override
  String get armNoMythic => 'Ancora nessun oggetto Mitico';

  @override
  String get armMythicHint =>
      'Sconfiggi i boss della campagna per una probabilità dello 0,5% per uccisione.';

  @override
  String get armMythicItems => 'Oggetti Mitici';

  @override
  String armSlotLv(String slot, int lvl) {
    return '$slot  •  Lv$lvl';
  }

  @override
  String armKeyword(String name) {
    return 'Parola chiave $name';
  }

  @override
  String get armSetItemsTitle => 'Oggetti Set';

  @override
  String armFraction(int a, int b) {
    return '$a / $b';
  }

  @override
  String get armEquippedLower => 'equipaggiato';

  @override
  String get armSetBonuses => 'BONUS SET';

  @override
  String armPc(Object n) {
    return '$n pz';
  }

  @override
  String get armUniqueBlurb =>
      'Gli oggetti unici sono vincolati alla classe e potenziano enormemente le tue abilità. Ognuno amplifica una specifica abilità di classe. Tasso di drop: 2% per uccisione boss.';

  @override
  String get armMythicBlurb =>
      'Il livello più raro generato proceduralmente. Gli oggetti mitici hanno 3 statistiche con i valori più alti possibili e un potente effetto parola chiave. Tasso di drop: 0,5% per uccisione boss.';

  @override
  String get armSetBlurb =>
      'Colleziona più pezzi dello stesso set per sbloccare potenti bonus. I set ora richiedono 6 pezzi per il bonus completo. Tasso di drop: 0,3% per uccisione boss.';

  @override
  String armArtifactBlurb(int count) {
    return '$count set di artefatti a tre pezzi. Equipaggia 2 pezzi verdi corrispondenti sulla griglia degli artefatti per un bonus parziale, tutti e 3 per il bonus completo. I pezzi dei set cadono da Dungeon, Boss Rush e boss della Campagna.';
  }

  @override
  String get armSetPieces => 'PEZZI DEL SET';

  @override
  String get armArtifactSets => 'Set di Artefatti';

  @override
  String armCollected(int a, int b) {
    return 'COLLEZIONATI  $a / $b pezzi distinti posseduti';
  }

  @override
  String endlessStage(int n) {
    return 'Fase $n';
  }

  @override
  String endlessNextReward(int n) {
    return 'Prossima ricompensa: Piano $n';
  }

  @override
  String get endlessChallengeBoss => 'SFIDA UN BOSS';

  @override
  String get endlessPremiumAutoClear =>
      '🔒  Raggiungi la Fase 5 della campagna per sconfiggere i boss automaticamente';

  @override
  String get endlessRewards => 'RICOMPENSE: ';

  @override
  String get endlessDrop => 'DROP: ';

  @override
  String get endlessGold => 'ORO';

  @override
  String get endlessXp => 'XP';

  @override
  String get endlessRespawns => 'RIGENERAZIONI';

  @override
  String endlessTowerShards(String n) {
    return '+$n FRAMMENTI TORRE';
  }

  @override
  String endlessMilestone(Object n) {
    return '★ TRAGUARDO: $n UCCISIONI ★';
  }

  @override
  String endlessMilestoneReward(String gold, Object s) {
    return '+$gold ORO  +$s ◆';
  }

  @override
  String get endlessEnemyStirs => 'Il nemico si agita di nuovo...';

  @override
  String get endlessDefeatBody =>
      'Il tuo eroe è stato sopraffatto.\nPotenzia le tue statistiche e riprova.';

  @override
  String get pvpNoStamina => 'Niente stamina! Si ricarica di 1 ogni 45 minuti.';

  @override
  String get pvpTitle => 'ARENA PVP';

  @override
  String get pvpSimLab => 'Lab Sim';

  @override
  String get pvpRefresh => 'Aggiorna classifica';

  @override
  String get pvpLeaderboard => 'CLASSIFICA';

  @override
  String pvpToday(String label) {
    return 'OGGI: $label';
  }

  @override
  String pvpWinsToday(Object wins, Object dmg) {
    return '$wins vittorie oggi  •  $dmg danno totale';
  }

  @override
  String get pvpClaimed => '✓ RISCOSSO';

  @override
  String get pvpNoChallengers => 'ANCORA NESSUNO SFIDANTE';

  @override
  String get pvpNoChallengersSub =>
      'Combatti un match per entrare in classifica\ne vedere come ti posizioni.';

  @override
  String pvpHpAc(Object hp, Object ac) {
    return 'PV:$hp  AC:$ac';
  }

  @override
  String get pvpStamina => 'STAMINA  ';

  @override
  String get pvpStaminaTip => 'La stamina recupera 1 cuore ogni 45 minuti.';

  @override
  String get pvpRating => 'PUNTEGGIO';

  @override
  String get pvpWins => 'VITTORIE';

  @override
  String get pvpLosses => 'SCONFITTE';

  @override
  String get pvpWL => 'V/S';

  @override
  String pvpLeague(String name) {
    return 'LEGA $name';
  }

  @override
  String get pvpNearRank => 'VICINO AL TUO RANGO';

  @override
  String get pvpPlayersAbove => '— giocatori appena sopra di te';

  @override
  String pvpClassLv(String cls, Object lvl) {
    return '$cls  Lv$lvl';
  }

  @override
  String get pvpChallenge => 'SFIDA';

  @override
  String get pvpBattleLog => 'REGISTRO BATTAGLIA';

  @override
  String get pvpBattleLogTip => 'Registro battaglia';

  @override
  String get pvpNoCombat => 'Ancora nessun combattimento.';

  @override
  String get pvpClose => 'CHIUDI';

  @override
  String pvpVs(String hero, String opp) {
    return 'PVP  —  $hero contro $opp';
  }

  @override
  String get pvpReturnArena => 'TORNA ALL\'ARENA';

  @override
  String get pvpFighting => 'In combattimento...';

  @override
  String invBagCount(Object n, Object cap) {
    return '($n/$cap)';
  }

  @override
  String invBuyTab(Object cost) {
    return '+ SCHEDA  $cost';
  }

  @override
  String get invAutoEquip => 'AUTO EQUIPAGGIA';

  @override
  String invTabN(Object n, Object count) {
    return 'SCHEDA $n  ($count)';
  }

  @override
  String get invEquipment => 'EQUIPAGGIAMENTO';

  @override
  String invBag(Object n, Object cap) {
    return 'BORSA  ($n/$cap)';
  }

  @override
  String get invUnequip => 'Rimuovi';

  @override
  String get invNoItems => 'Nessun oggetto in questa scheda.';

  @override
  String invReqClass(String cls) {
    return 'Richiede $cls';
  }

  @override
  String invReqLevel(Object lvl) {
    return 'Richiede il Livello $lvl';
  }

  @override
  String invReqTier(Object t) {
    return 'Richiede il Livello $t';
  }

  @override
  String get invCannotEquip => 'Non Equipaggiabile';

  @override
  String get invEquip => 'Equipaggia';

  @override
  String get invUnlock => 'Sblocca 🔓';

  @override
  String get invLock => 'Blocca 🔒';

  @override
  String get invDiscard => 'Scarta';

  @override
  String get invAny => 'Tutti';

  @override
  String invUniqueOnly(String cls) {
    return '★ Unico — solo $cls';
  }

  @override
  String get invWrongClass => '(classe errata)';

  @override
  String get invColStat => 'STAT';

  @override
  String get invColThis => 'QUESTO';

  @override
  String get invColEqpd => 'EQUIP.';

  @override
  String get invColDiff => 'DIFF';

  @override
  String get invEmptySocket => 'Incastro Vuoto';

  @override
  String get invCraftGems => 'Crea gemme in Fucina → scheda Gemme';

  @override
  String get invRemove => 'RIMUOVI';

  @override
  String get invSocket => 'INCASTONA';

  @override
  String invChooseGem(String name) {
    return 'Scegli una gemma da incastonare in $name';
  }

  @override
  String invOnThis(String slot, String bonus) {
    return 'Su questo $slot: $bonus';
  }

  @override
  String get invRemoveGem => 'Rimuovere la Gemma?';

  @override
  String get invDestroy => 'DISTRUGGI';

  @override
  String get invSort => 'Ordina:';

  @override
  String get invFilter => 'Filtra:';

  @override
  String invGemsAvailable(Object count) {
    return '$count gemma/e disponibili da incastonare';
  }

  @override
  String invRemoveBody(String name) {
    return '$name sarà distrutta. Le gemme non possono essere recuperate una volta rimosse.';
  }

  @override
  String invReplaceBody(String old, String gnew) {
    return '$old sarà distrutta e sostituita con $gnew.';
  }

  @override
  String get npcRoster => 'ROSTER';

  @override
  String get npcSynergies => 'SINERGIE';

  @override
  String get npcTitle => 'MERCENARI';

  @override
  String get npcTotalBonuses => 'BONUS ATTIVI TOTALI';

  @override
  String get npcBattleParty => 'GRUPPO DI BATTAGLIA';

  @override
  String npcFielded(Object count, Object max) {
    return '$count / $max schierati';
  }

  @override
  String get npcUnknown => 'Mercenario Sconosciuto';

  @override
  String npcBattleAbility(String name) {
    return 'ABILITÀ DI BATTAGLIA: $name';
  }

  @override
  String npcUnlock(String label) {
    return 'Sblocco: $label';
  }

  @override
  String npcProgress(Object a, Object b) {
    return '$a / $b';
  }

  @override
  String npcLvTalent(Object n) {
    return 'TALENTO LV $n';
  }

  @override
  String npcChosen(String name) {
    return 'SCELTO: $name';
  }

  @override
  String get npcMilestoneComplete => 'TRAGUARDO COMPLETATO — RECLUTAMENTO...';

  @override
  String get npcMax => '★ MAX';

  @override
  String get npcStarRank => 'RANGO STELLA';

  @override
  String npcStars(Object a, Object b) {
    return '$a / $b';
  }

  @override
  String get npcFullyAscended =>
      '★ COMPLETAMENTE ASCESO — ogni stella aggiunge +1 livello effettivo.';

  @override
  String npcAscendStar(Object n) {
    return 'ASCENDI ★$n';
  }

  @override
  String npcYouHave(Object n) {
    return 'Ne hai: $n Mythril';
  }

  @override
  String get npcStarInfo =>
      'Ogni stella = +1 livello effettivo del bonus di questo mercenario.';

  @override
  String get npcPassiveOnly => 'Solo bonus passivi — sempre attivi.';

  @override
  String npcCostShards(Object n) {
    return 'Costo: ◆ $n Frammenti';
  }

  @override
  String get npcTutorial =>
      'I mercenari sono compagni che si uniscono permanentemente quando raggiungi certi traguardi. 🤝 Ognuno fornisce bonus passivi al combattimento in ogni battaglia e può creare sinergie con gli altri per potenza extra.';

  @override
  String npcRecruited(Object a, Object b) {
    return '$a / $b  reclutati';
  }

  @override
  String get npcNoMercs =>
      'Ancora nessun mercenario reclutato. Soddisfa i traguardi per sbloccarli.';

  @override
  String npcChipDamage(Object n) {
    return '+$n% Danno';
  }

  @override
  String npcChipAc(Object n) {
    return '+$n% AC';
  }

  @override
  String npcChipShards(Object n) {
    return '+$n% Frammenti';
  }

  @override
  String npcChipHp(Object n) {
    return '+$n% PV';
  }

  @override
  String get shopTabBundles => 'PACCHETTI';

  @override
  String get shopTabVip => 'VIP';

  @override
  String get shopTabStarter => 'INIZIALI';

  @override
  String get shopTabResources => 'RISORSE';

  @override
  String get shopTabCosmetics => 'COSMETICI';

  @override
  String get shopSecBundles => 'PACCHETTI ZCOIN';

  @override
  String get shopSecBundlesSub => 'Valuta premium per il Negozio';

  @override
  String get shopSecVip => 'ABBONAMENTI VIP';

  @override
  String get shopSecVipSub => 'Vantaggi e benefici ricorrenti';

  @override
  String get shopSecStarter => 'PACCHETTI INIZIALI';

  @override
  String get shopSecStarterSub => 'Pacchetti ad acquisto singolo';

  @override
  String get shopSecResources => 'RISORSE';

  @override
  String get shopSecResourcesSub => 'Spendi ZCoin in oro e materiali';

  @override
  String get shopSecAuras => 'AURE';

  @override
  String get shopSecAurasSub =>
      'Equipaggia un bagliore — i bonus delle aure possedute si cumulano sempre';

  @override
  String get shopSecBoosts => 'BOOST';

  @override
  String get shopSecBoostsSub => 'Boost permanenti alle statistiche';

  @override
  String get shopSecTitles => 'TITOLI';

  @override
  String get shopSecTitlesSub => 'Un rango mostrato sotto il tuo nome';

  @override
  String get shopSecColours => 'COLORI NOME';

  @override
  String get shopSecColoursSub => 'Colore + bagliore per il nome del tuo eroe';

  @override
  String get shopSecFrames => 'CORNICI';

  @override
  String get shopSecFramesSub => 'Una cornice attorno al ritratto del tuo eroe';

  @override
  String get shopSecSlots => 'SLOT PERSONAGGIO';

  @override
  String get shopSecSlotsSub => 'Slot di salvataggio personaggio extra';

  @override
  String get shopPremiumArmor => 'ARMATURA DI CLASSE PREMIUM';

  @override
  String shopEndgameSkin(String cls) {
    return '$cls · Skin di fine gioco';
  }

  @override
  String get shopIncludedBonuses => 'BONUS INCLUSI';

  @override
  String get shopEverySkin => 'ogni bonus skin del negozio, combinati';

  @override
  String get shopEquippedCheck => '✓ EQUIPAGGIATO';

  @override
  String get shopUnequip => 'RIMUOVI';

  @override
  String shopUnlockPrice(String price) {
    return 'SBLOCCA  ·  $price';
  }

  @override
  String get shopStoreUnavailable =>
      'Negozio non disponibile — riprova più tardi.';

  @override
  String get shopVipSub => 'ABBONAMENTO VIP';

  @override
  String get shopSubscribed => '✓ ABBONATO';

  @override
  String shopSubscribe(String price) {
    return 'ABBONATI  $price';
  }

  @override
  String get shopEverythingPlus => 'Tutto il Patto del Vanguard, più:';

  @override
  String get shopIncludedPerks => 'VANTAGGI INCLUSI';

  @override
  String get shopGlow => '✦ BAGLIORE';

  @override
  String get shopExclusive => 'ESCLUSIVO';

  @override
  String get shopNoAd => 'Nessun annuncio disponibile ora — riprova più tardi.';

  @override
  String get shopWatchAd => 'Guarda un Annuncio';

  @override
  String get shopComeBackTomorrow => 'Torna domani per altri ZCoin gratis!';

  @override
  String get shopWait => 'ATTENDI...';

  @override
  String get shopWatch => 'GUARDA';

  @override
  String get shopRewardEarned => 'RICOMPENSA OTTENUTA';

  @override
  String shopPlusZcoins(Object amount) {
    return '+$amount ZCoin';
  }

  @override
  String get shopCollect => 'RACCOGLI';

  @override
  String get shopPurchasesRestored =>
      'Acquisti ripristinati. Eventuali abbonamenti o pacchetti attivi sono stati riapplicati.';

  @override
  String get shopRestorePurchases => 'Ripristina Acquisti';

  @override
  String artSalvageTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Smantellare $count artefatti?',
      one: 'Smantellare $count artefatto?',
    );
    return '$_temp0';
  }

  @override
  String get artSalvage => 'SMANTELLA';

  @override
  String artSalvaged(int n, Object gained) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Smantellati $n artefatti per ◆ $gained mythril.',
      one: 'Smantellato $n artefatto per ◆ $gained mythril.',
    );
    return '$_temp0';
  }

  @override
  String get artTable => 'TAVOLO DEGLI ARTEFATTI';

  @override
  String artSlots(Object n, Object max) {
    return '$n/$max slot';
  }

  @override
  String artAutoEquipped(Object n) {
    return 'Equipaggiati automaticamente i $n migliori artefatti.';
  }

  @override
  String get artNoneToEquip => 'Nessun artefatto da equipaggiare.';

  @override
  String get artAutoEquip => '⚡ AUTO-EQUIPAGGIA';

  @override
  String get artSalvageBtn => '♻ SMANTELLA';

  @override
  String get artTitle => 'ARTEFATTI';

  @override
  String get artPlaceHint =>
      'Posiziona gli artefatti sul tavolo per ottenere bonus.';

  @override
  String get artTableBonuses => 'BONUS DEL TAVOLO';

  @override
  String get artCollection => 'COLLEZIONE';

  @override
  String artCount(Object n) {
    return '($n)';
  }

  @override
  String artTapToPlace(String name) {
    return 'Tocca una cella della griglia per posizionare \"$name\"';
  }

  @override
  String get artTapCancel => 'tocca di nuovo per annullare';

  @override
  String get artSet => 'SET';

  @override
  String artUpgradeCost(Object cost) {
    return '$cost Mythril';
  }

  @override
  String artNoSets(Object n) {
    return 'Ancora nessun pezzo Set equipaggiato — $n set da scoprire.';
  }

  @override
  String artCountOf3(Object count) {
    return '$count / 3';
  }

  @override
  String get artHowToGet => 'COME OTTENERE GLI ARTEFATTI';

  @override
  String get artRowCampaign => 'Boss della Campagna';

  @override
  String get artRowCampaignDesc =>
      'circa il 25% di probabilità di drop a ogni uccisione di fase boss.';

  @override
  String get artRowDungeon => 'Giri di Dungeon';

  @override
  String get artRowDungeonDesc =>
      'ogni boss che sconfiggi ne lascia uno — fino a 2 per giro. Il miglior farm costante.';

  @override
  String get artRowBossRush => 'Boss Rush';

  @override
  String get artRowBossRushDesc =>
      'completa un giro con rango A o S per guadagnare un artefatto.';

  @override
  String artSalvageBody(int count, Object mythril) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Distruggere permanentemente tutti i $count artefatti non equipaggiati per ◆ $mythril mythril? Gli artefatti equipaggiati vengono mantenuti.',
      one:
          'Distruggere permanentemente $count artefatto non equipaggiato per ◆ $mythril mythril? Gli artefatti equipaggiati vengono mantenuti.',
    );
    return '$_temp0';
  }

  @override
  String get artSetBlurb =>
      'Colleziona pezzi Set verdi corrispondenti. 2 equipaggiati = bonus parziale, tutti e 3 = bonus completo.';

  @override
  String get art2Set => '2 Pezzi';

  @override
  String get art3Set => '3 Pezzi';

  @override
  String get ptEssence => 'essenza';

  @override
  String ptTheClass(String cls) {
    return 'IL $cls';
  }

  @override
  String ptRespecBranch(String branch) {
    return 'Riassegnare $branch?';
  }

  @override
  String ptRefund(Object refund) {
    return 'Rimborsa $refund essenza (75%)';
  }

  @override
  String get ptRespec => 'Riassegna';

  @override
  String get ptCrossBranch => 'INTER-RAMO';

  @override
  String get ptFullRespec => 'Riassegnazione Completa?';

  @override
  String get ptRespec50 => 'Riassegna (50 ZC)';

  @override
  String get ptFullRespecBtn => 'RIASSEGNAZIONE COMPLETA (50 ZC)';

  @override
  String get ptTitle => 'ALBERO PASSIVO';

  @override
  String get ptNow => 'ORA';

  @override
  String ptUpgradeCost(Object cost) {
    return 'POTENZIA  ($cost ✦)';
  }

  @override
  String get ptLocked => 'BLOCCATO — spendi 25 gradi in più rami';

  @override
  String get ptLockedMax =>
      'BLOCCATO — porta prima al massimo tutti i nodi del ramo';

  @override
  String ptMaxRankTotal(String val) {
    return 'GRADO MAX — $val totale';
  }

  @override
  String ptFullRespecBody(Object refund) {
    return 'Azzera TUTTI i nodi passivi.\nRimborsa $refund essenza (60%).\nCosto: 50 zcoin.';
  }

  @override
  String ptNodesUnlocked(Object count) {
    return '$count nodi sbloccati';
  }

  @override
  String get ptTutorial =>
      'Hai guadagnato Frammenti ◆ — spendili qui su nodi passivi permanenti che non si azzerano mai. Il ramo della tua classe è in cima. Ogni nodo sale fino al grado 5 per bonus maggiori.';

  @override
  String ptBranchesAt25(Object count) {
    return '$count / 5 rami a 25';
  }

  @override
  String get homeExp => 'EXP';

  @override
  String get homeResources => 'Risorse';

  @override
  String get homeGold => 'ORO';

  @override
  String get homeShards => 'FRAMMENTI';

  @override
  String get homeZcoins => 'ZCOIN';

  @override
  String get homeMythril => 'MYTHRIL';

  @override
  String get homeIdleMin => 'PASSIVO/min';

  @override
  String get homeGoldTip =>
      'Oro\nGuadagnato da battaglie e guadagno passivo.\nSpendi in Potenziamenti e nel Negozio.';

  @override
  String get homeShardsTip =>
      'Frammenti\nGuadagnati da uccisioni di nemici, Dungeon, Spedizioni e Gauntlet.\nSpendi su potenziamenti delle abilità, potenziamenti degli oggetti e nodi dell\'Albero Passivo.';

  @override
  String get homeZcoinsTip =>
      'ZCoin\nGuadagnati da obiettivi e scrigni giornalieri.\nSpendi nel Negozio Aure per skin, animali e aure.';

  @override
  String get homeMythrilTip =>
      'Mythril\nGuadagnato da Dungeon, Boss Rush e traguardi di prestigio.\nSpendi su potenziamenti degli Artefatti, ritiro degli affissi dei dungeon e benedizioni degli altari.';

  @override
  String get homeIdleTip =>
      'Oro Passivo / min\nOro guadagnato automaticamente ogni minuto mentre sei offline.\nAumenta con il livello eroe, i potenziamenti passivi e gli animali.';

  @override
  String get homeCurrentCampaign => 'Campagna Attuale';

  @override
  String homeStage(Object n) {
    return 'FASE $n';
  }

  @override
  String homeNextGoal(Object reward) {
    return 'PROSSIMO: SBLOCCA $reward';
  }

  @override
  String homeNextGoalProgress(Object remaining, Object stage) {
    return 'mancano $remaining fasi — supera la Fase $stage';
  }

  @override
  String get demoModeLocked =>
      'Sbloccato nel gioco completo. La demo include l\'intera campagna — ottieni il gioco completo per Dungeon, PvP e i livelli di difficoltà di fine gioco.';

  @override
  String get demoFullGameCta => 'OTTIENI IL GIOCO COMPLETO';

  @override
  String get homeSecCombat => 'COMBATTIMENTO';

  @override
  String get homeSecSocial => 'SOCIALE';

  @override
  String get homeNavChallengeGauntlet => 'GAUNTLET DELLA SFIDA';

  @override
  String get homeNavBountyBoard => 'BACHECA DELLE TAGLIE';

  @override
  String get homeNavSeasonPass => 'PASS STAGIONALE';

  @override
  String get homeNavWorldEvent => 'EVENTO MONDIALE';

  @override
  String get homeNavLeaderboard => 'CLASSIFICA';

  @override
  String get homeNavChallengeModifiers => 'MODIFICATORI DI SFIDA';

  @override
  String get homeQuickAccess => 'ACCESSO RAPIDO';

  @override
  String get homeGettingStarted => 'PER INIZIARE';

  @override
  String get homeStep1 => 'Vinci la tua prima battaglia della Campagna';

  @override
  String get homeStep2 =>
      'Fai salire di livello il tuo eroe — visita la Scheda Personaggio';

  @override
  String get homeStep3 =>
      'Apri EROE e compra il tuo primo potenziamento del Punteggio di Caratteristica';

  @override
  String get homeStep4 =>
      'Raggiungi la Fase 5 — si sbloccano Abilità e Sfide Giornaliere!';

  @override
  String get homeHeroSubtitle =>
      'POTENZIAMENTI  •  ARMERIA  •  ALLEATI  •  CODICE';

  @override
  String get homeTomorrow => 'Domani: ';

  @override
  String get dailyWeekly => 'SETTIMANALE';

  @override
  String get dailyClaimAll => 'RISCUOTI TUTTO';

  @override
  String get dailyHowItWorks => 'Come Funziona';

  @override
  String get dailyThisWeek => 'SFIDE DI QUESTA SETTIMANA';

  @override
  String dailyCompleted(Object claimed, Object total) {
    return '$claimed / $total completate';
  }

  @override
  String get dailyWeeklyLoading => 'Caricamento sfide settimanali...';

  @override
  String get dailyAboutWeekly => 'Sulle Sfide Settimanali';

  @override
  String get dailyReady => 'PRONTO';

  @override
  String get dailyTodayProgress => 'PROGRESSO DI OGGI';

  @override
  String get dailyChest => 'SCRIGNO GIORNALIERO';

  @override
  String get dailyClaimedTomorrow => 'Riscosso! Torna domani.';

  @override
  String get dailyHintKill => 'Uccidi nemici';

  @override
  String get dailyHintKillD => 'Combatti in modalità Campagna o Endless';

  @override
  String get dailyHintWin => 'Vinci battaglie';

  @override
  String get dailyHintWinD => 'Sconfiggere un nemico conta come vittoria';

  @override
  String get dailyHintBoss => 'Sconfiggi boss';

  @override
  String get dailyHintBossD => 'Fase 5, 10, 15, 20, 25 o ogni 5ª in Endless';

  @override
  String get dailyHintAbility => 'Usa abilità';

  @override
  String get dailyHintAbilityD =>
      'Le abilità attive si attivano automaticamente in battaglia';

  @override
  String get dailyHintEquip => 'Equipaggia oggetto';

  @override
  String get dailyHintEquipD =>
      'Tocca un oggetto della borsa → Equipaggia nell\'Inventario';

  @override
  String get dailyHintGold => 'Raggiungi oro';

  @override
  String get dailyHintGoldD =>
      'Basta avere quell\'ammontare d\'oro nel tuo tesoretto';

  @override
  String get dailyHintDamage => 'Infliggi danno';

  @override
  String get dailyHintDamageD =>
      'Danno cumulativo inflitto in qualsiasi modalità';

  @override
  String get dailyHintIdle => 'Raccogli passivo';

  @override
  String get dailyHintIdleD =>
      'Tocca la ricompensa passiva nella schermata iniziale';

  @override
  String get dailyHintResets => 'Reset';

  @override
  String get dailyHintResetsD => 'Ogni lunedì — 5 nuove sfide ogni settimana';

  @override
  String get dailyHintRewards => 'Ricompense';

  @override
  String get dailyHintRewardsD =>
      'Più grandi delle giornaliere: essenza, mythril, ZCoin';

  @override
  String get dailyHintSeasonXp => 'XP Stagionale';

  @override
  String get dailyHintSeasonXpD =>
      '+50 XP stagionale per ogni sfida settimanale riscossa';

  @override
  String get dailyHintProgress => 'Progresso';

  @override
  String get dailyHintProgressD =>
      'Conta dalla mezzanotte di lunedì, non dalla riscossione';

  @override
  String get dailyTutorial =>
      'Completa le sfide giornaliere per guadagnare oro, frammenti, essenza e ZCoin. Tutte le 7 sfide si azzerano ogni giorno. Completale tutte per uno scrigno bonus!';

  @override
  String petOwned(Object a, Object b) {
    return '$a / $b  posseduti';
  }

  @override
  String get petTitle => 'COMPAGNI';

  @override
  String get petActiveBonuses => 'BONUS ATTIVI (tutti gli animali posseduti)';

  @override
  String get petNoCompanion => 'Nessun compagno equipaggiato';

  @override
  String get petEquipHint =>
      'Equipaggia un animale per farlo apparire in battaglia.';

  @override
  String get petPremium => '★ PREMIUM';

  @override
  String get petInBattle => 'IN BATTAGLIA';

  @override
  String petRecruitTitle(String name) {
    return 'Reclutare $name?';
  }

  @override
  String get petRecruit => 'RECLUTA';

  @override
  String petEvolveTitle(String name) {
    return 'Evolvere $name?';
  }

  @override
  String petEvolveN(Object n) {
    return 'EVOLVI  Evo $n';
  }

  @override
  String get petTutorial =>
      'I compagni animali si uniscono a te in battaglia e cumulano i loro bonus passivamente — anche quelli non equipaggiati. Equipaggiane uno per farlo apparire al tuo fianco durante i combattimenti. Evolvi due volte gli animali posseduti per raddoppiarne il valore del bonus.';

  @override
  String petRecruitBody(String desc, String bonus, Object cost) {
    return '$desc\n\nBonus: $bonus\n\nCosto: $cost ZCoin';
  }

  @override
  String petEvolveBody(Object level, String bonus, Object cost) {
    return 'Potenzia all\'Evoluzione $level.\n\nNuovo bonus: +$bonus\nCosto: $cost ZCoin';
  }

  @override
  String get questTitle => 'CATENE DI MISSIONI';

  @override
  String get questAdventure => 'CATENA DI MISSIONI AVVENTURA';

  @override
  String get questAdventureSub =>
      'Impara ogni sistema di gioco sulla strada per la fase 100.';

  @override
  String questUnlocksLv30(Object lvl) {
    return 'Si sblocca al Livello 30  (attuale: $lvl)';
  }

  @override
  String get questUltUnlocked => 'ABILITÀ SUPREMA SBLOCCATA';

  @override
  String questUltAvailable(String cls) {
    return 'La suprema del $cls è ora disponibile in battaglia.';
  }

  @override
  String get questProgressLabel => 'Progresso';

  @override
  String questCompleteFirst(Object n) {
    return 'Completa prima la missione $n per sbloccare.';
  }

  @override
  String get questClaimReward => 'RISCUOTI RICOMPENSA';

  @override
  String get questRewardLabel => 'Ricompensa: ';

  @override
  String questClassQuestline(String cls) {
    return 'CATENA DI MISSIONI DEL $cls';
  }

  @override
  String get questComplete5 =>
      'Completa 5 missioni per sbloccare l\'Abilità Suprema.';

  @override
  String get subTitle => 'SPECIALIZZAZIONE';

  @override
  String get subLevel50 => 'SPECIALIZZAZIONE DI LIVELLO 50';

  @override
  String subChooseBody(String cls, Object cost) {
    return 'Scegli una specializzazione per il tuo $cls. Concede un potente bonus culmine più bonus alle statistiche, applicati immediatamente. Puoi cambiarla in seguito per $cost ZCoin.';
  }

  @override
  String subClassSpecs(String cls, Object n) {
    return 'SPECIALIZZAZIONI DEL $cls  ($n)';
  }

  @override
  String subUnlocksAt(Object lvl) {
    return 'La specializzazione si sblocca al Livello $lvl.';
  }

  @override
  String subChooseTitle(String name) {
    return 'Scegliere $name?';
  }

  @override
  String get subStatBonuses => 'BONUS ALLE STATISTICHE';

  @override
  String get subCapstone => 'BONUS CULMINE';

  @override
  String get subSpecialEffect => 'EFFETTO SPECIALE';

  @override
  String subChangeLater(Object cost) {
    return 'Puoi cambiarla in seguito per $cost ZCoin.';
  }

  @override
  String get subCouldNotSet =>
      'Impossibile impostare la specializzazione — riprova.';

  @override
  String subChangeSpec(Object cost) {
    return 'CAMBIA SPECIALIZZAZIONE  —  $cost ZCoin';
  }

  @override
  String get subChangeTitle => 'Cambiare specializzazione?';

  @override
  String subChangeBody(Object cost, Object zcoins) {
    return 'Spendere $cost ZCoin per cancellare la tua specializzazione attuale e sceglierne una nuova?\n\nI tuoi ZCoin: $zcoins';
  }

  @override
  String get subNotEnough => 'ZCoin insufficienti per riassegnare.';

  @override
  String get subActiveSubclass => 'SOTTOCLASSE ATTIVA';

  @override
  String get subChosen => 'SCELTA';

  @override
  String get subActive => 'ATTIVA';

  @override
  String get subChoosePath => 'SCEGLI QUESTO CAMMINO';

  @override
  String get expTitle => 'SPEDIZIONI';

  @override
  String get expCollectAll => 'RACCOGLI TUTTO';

  @override
  String get expDispatchAll => 'INVIA TUTTI';

  @override
  String get expNoMercs => 'Ancora Nessun Mercenario';

  @override
  String get expNoMercsSub =>
      'Recluta mercenari dalla scheda MERCENARI nell\'Hub Eroe per inviarli in spedizione.';

  @override
  String get expTodayLocations => 'LUOGHI DI OGGI';

  @override
  String expRefreshIn(String time) {
    return '🔄 $time';
  }

  @override
  String get expYourParty => 'IL TUO GRUPPO';

  @override
  String get expDispatch => 'INVIA';

  @override
  String get expDone => 'FATTO';

  @override
  String get expCollectRewards => 'RACCOGLI RICOMPENSE';

  @override
  String get expInProgress => 'IN CORSO...';

  @override
  String expReturned(String name) {
    return '$name è tornato!';
  }

  @override
  String get expDiscovery => '✦  SCOPERTA';

  @override
  String get expGreat => 'OTTIMO';

  @override
  String expDispatchMerc(String name) {
    return 'INVIA $name';
  }

  @override
  String get expChooseLocation => 'SCEGLI LUOGO';

  @override
  String get expDuration => 'DURATA';

  @override
  String get expEstRewards => 'RICOMPENSE STIMATE';

  @override
  String get expSend => 'INVIA IN SPEDIZIONE';

  @override
  String get acctSignInFailed => 'Accesso annullato o fallito.';

  @override
  String get acctSignOutTitle => 'Disconnettersi?';

  @override
  String get acctSignOut => 'Disconnetti';

  @override
  String get acctSignOutBody =>
      'Il tuo salvataggio locale viene mantenuto. La sincronizzazione cloud si interromperà finché non accedi di nuovo.';

  @override
  String get acctDeleteTitle => 'Eliminare account e dati?';

  @override
  String get acctDeleteAll => 'ELIMINA TUTTO';

  @override
  String get acctDeleteBody =>
      'Questo elimina definitivamente il tuo account e TUTTI i dati — ogni personaggio, il tuo salvataggio cloud, la posizione PvP e le voci di classifica. L\'operazione non può essere annullata.';

  @override
  String get acctDeleted => 'Account eliminato';

  @override
  String get acctDeletedBody =>
      'Il tuo account e tutti i dati sono stati rimossi. L\'app ora si chiuderà.';

  @override
  String get acctClose => 'Chiudi';

  @override
  String get acctPlayer => 'Giocatore';

  @override
  String get acctSyncNow => 'SINCRONIZZA ORA';

  @override
  String get acctSignOutBtn => 'DISCONNETTI';

  @override
  String get acctSignInGoogle => 'ACCEDI CON GOOGLE';

  @override
  String get acctDeleteAccount => 'ELIMINA ACCOUNT';

  @override
  String get acctDangerSub =>
      'Elimina definitivamente il tuo account e tutti i dati associati.';

  @override
  String get acctLinked => 'Account Google collegato';

  @override
  String get acctNotSynced => 'Non ancora sincronizzato in questa sessione';

  @override
  String get acctNoAccount => 'Nessun account collegato';

  @override
  String get acctAboutCloud => 'SUI SALVATAGGI CLOUD';

  @override
  String get acctCloud1 =>
      'I tuoi progressi si sincronizzano automaticamente ogni 5 minuti quando sei connesso.';

  @override
  String get acctCloud2 =>
      'Gioca su qualsiasi dispositivo Windows con lo stesso account Google.';

  @override
  String get acctCloud3 =>
      'I salvataggi cloud sono conservati in sicurezza con il tuo account Google.';

  @override
  String get invhTabGear => 'EQUIP.';

  @override
  String get invhTabGems => 'GEMME';

  @override
  String get invhTabRunes => 'RUNE';

  @override
  String get invhArcaneDust => 'Polvere Arcana';

  @override
  String invhBag(Object n, Object max) {
    return 'Borsa: $n/$max';
  }

  @override
  String get invhCraftGem => 'CREA GEMMA';

  @override
  String invhCraftTypeGem(String type, Object cost) {
    return 'CREA GEMMA $type  ($cost Polvere Arcana)';
  }

  @override
  String get invhOwnedGems => 'GEMME POSSEDUTE';

  @override
  String invhDismantleBody(String bonus, Object dust) {
    return '$bonus\n\nIncastona in un\'ARMA per +DANNO%, o in un\'ARMATURA per +RES% dell\'elemento di questa gemma.\n\nSmantellare restituisce $dust Polvere Arcana.';
  }

  @override
  String invhDismantle(Object dust) {
    return 'SMANTELLA (+$dust Polvere Arcana)';
  }

  @override
  String invhGemTooltip(String name, String bonus) {
    return '$name\n$bonus\nTocca per smantellare';
  }

  @override
  String get invhTutGear =>
      'Il tuo primo pezzo di equipaggiamento è caduto! Equipaggialo qui per aumentare le tue statistiche.';

  @override
  String get invhTutForge =>
      'Combina due oggetti dello stesso slot per creare un pezzo di rarità superiore, o riforgia le statistiche.';

  @override
  String get invhTutRunes =>
      'Crea Rune per bonus temporanei al combattimento. Raccogli polvere smantellando l\'equipaggiamento.';

  @override
  String get invhTutArtifacts =>
      'Posiziona gli artefatti nella griglia per bonus passivi permanenti.';

  @override
  String get invhNoGear =>
      'Ancora nessun equipaggiamento.\nSconfiggi i nemici per trovare il tuo primo oggetto!';

  @override
  String get ascTitle => 'ASCENSIONE';

  @override
  String get ascMetaBoard => 'META-TABELLONE';

  @override
  String ascApPoints(Object points) {
    return '$points PA';
  }

  @override
  String get ascLevelLabel => 'Livello Ascensione: ';

  @override
  String get ascPrestigeLabel => 'Livello Prestigio: ';

  @override
  String get ascBody =>
      'L\'Ascensione è il reset più profondo — converte le tue Rinascite in Punti Ascensione (PA). Guadagni 1 PA per ogni Rinascita che sacrifichi, quindi più ne accumuli prima di ascendere, maggiore è la ricompensa.\n\nSpendi i PA in due modi — entrambi permanenti ed entrambi sopravvivono a ogni reset futuro:\n• Il Meta-Tabellone sottostante (XP, oro, danno, bonus passivi e di prestigio)\n• Ascendi le tue abilità di classe nella schermata Abilità (+10% potenza per livello, fino a 60 PA per personaggio)\n\nMANTIENI:  Bonus Ascensione e PA spesi, Artefatti, Mythril, Frammenti Torre, Maestria Elementale.\nPERDI:  tutte le Rinascite, il livello eroe, l\'oro, l\'equipaggiamento, la sottoclasse, i gradi delle abilità e i progressi della campagna.';

  @override
  String ascRequires(Object prestige) {
    return 'Richiede il Livello Prestigio 5 per Ascendere  (attuale: $prestige/5)';
  }

  @override
  String ascAscendAp(Object ap) {
    return 'ASCENDI  (+$ap PA)';
  }

  @override
  String get ascConfirmTitle => 'Ascendere?';

  @override
  String ascConfirmBody(Object rebirths, Object ap) {
    return 'Sacrifica $rebirths Rinascita/e per $ap Punto/i Ascensione.\n\nMANTIENI: Bonus Ascensione, Artefatti, Mythril, Frammenti Torre, Ascensioni delle Abilità.\nPERDI: tutte le Rinascite, il livello eroe, l\'oro, l\'equipaggiamento, la sottoclasse, i gradi delle abilità, i progressi della campagna.\n\nL\'operazione non può essere annullata.';
  }

  @override
  String get weOmegaShop => 'NEGOZIO OMEGA';

  @override
  String get weNowHunting => 'ORA A CACCIA DI';

  @override
  String get weDamageLabel => 'Danno: ';

  @override
  String weEndsIn(Object d, Object h, Object m) {
    return 'L\'evento termina tra  ${d}g ${h}h ${m}m';
  }

  @override
  String get weHowToEarn => 'COME GUADAGNARE GETTONI';

  @override
  String weHowToEarnDesc(String name) {
    return 'I $name hanno il 15% di probabilità di apparire durante qualsiasi battaglia. Sconfiggili per 1–3 Gettoni Evento ciascuno.';
  }

  @override
  String get weEventBoss => '⚔ BOSS EVENTO';

  @override
  String get weClaimLegendary =>
      'RISCUOTI EQUIPAGGIAMENTO LEGGENDARIO  (1 🏆 Gettone Boss)';

  @override
  String weGearForged(String name, Object lv) {
    return '$name forgiato al Lv$lv! Controlla la tua borsa.';
  }

  @override
  String weRewardClaimed(String name) {
    return '$name riscosso!';
  }

  @override
  String get gauLeaderboard => 'Classifica del Gauntlet';

  @override
  String get gauRewardPreview => 'ANTEPRIMA RICOMPENSA (al completamento)';

  @override
  String get gauAutoRestart => 'AUTO — riavvio con i tuoi modificatori—';

  @override
  String get gauBackToGauntlet => 'TORNA AL GAUNTLET';

  @override
  String gauWave(Object n, Object total) {
    return 'ONDATA $n / $total';
  }

  @override
  String gauKills(Object kills) {
    return '$kills UCCISIONI';
  }

  @override
  String gauEssenceBonus(Object pct) {
    return '+$pct% essenza';
  }

  @override
  String get brLeaderboard => 'Classifica del Boss Rush';

  @override
  String get brBestScore => 'MIGLIOR PUNTEGGIO: ';

  @override
  String brBossProgress(Object n, Object total) {
    return 'BOSS $n / $total';
  }

  @override
  String get brPlayAgain => 'GIOCA ANCORA';

  @override
  String get brPossibleRewards => 'POSSIBILI RICOMPENSE';

  @override
  String get brRewShards => 'Frammenti';

  @override
  String get brRewShardsD => '10 per boss  ·  +30 al completamento totale';

  @override
  String get brRewEchoes => 'Echi';

  @override
  String get brRewEchoesD => '6 per boss  ·  +25 al completamento totale';

  @override
  String get brRewZcoins => 'ZCoin';

  @override
  String get brRewZcoinsD => '15 al completamento totale';

  @override
  String get brRewMythril => 'Mythril';

  @override
  String get brRewMythrilD => 'In scala con il rango finale';

  @override
  String get brRewArtifact => 'Artefatto';

  @override
  String get brRewArtifactD => 'Drop casuale ai completamenti di rango A / S';

  @override
  String get prgShop => 'NEGOZIO PARAGON';

  @override
  String get prgActiveBonuses => 'BONUS ATTIVI';

  @override
  String get prgBoard => '✦ TABELLONE PARAGON';

  @override
  String get prgBoardHint =>
      'Investi punti in una direzione — i gradi scalano all\'infinito.';

  @override
  String prgRank(Object rank) {
    return 'Grado $rank';
  }

  @override
  String get prgTutorial =>
      '✦ I Punti Paragon si guadagnano salendo di livello — 1 per livello. Spendili sul Tabellone Paragon e nel Negozio qui sotto per potenza permanente che non si azzera mai.';

  @override
  String get prgShopSub =>
      'Spendi i Punti Paragon su potenziamenti permanenti che persistono in tutti i giri futuri.';

  @override
  String achClaimedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '🏆  $count OBIETTIVI RISCOSSI',
      one: '🏆  $count OBIETTIVO RISCOSSO',
    );
    return '$_temp0';
  }

  @override
  String get achYouReceived => 'Hai ricevuto:';

  @override
  String get achNice => 'BENE!';

  @override
  String achClaimAll(Object n) {
    return 'RISCUOTI TUTTO ($n)';
  }

  @override
  String get achEconomy => 'ECONOMIA E SISTEMI';

  @override
  String get achProgress => 'PROGRESSO';

  @override
  String achClaimed(Object claimed, Object total) {
    return '$claimed / $total riscossi';
  }

  @override
  String achReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obiettivi pronti da riscuotere!',
      one: '$count obiettivo pronto da riscuotere!',
    );
    return '$_temp0';
  }

  @override
  String get runeTitle => 'RUNE DELLE ABILITÀ';

  @override
  String get runeArcaneDust => '🌀 Polvere Arcana: ';

  @override
  String runeOwned(Object a, Object b) {
    return '📜 Possedute: $a/$b';
  }

  @override
  String get runeNone => 'Nessuna runa disponibile per questa classe.';

  @override
  String get runeAppBar => 'RUNE';

  @override
  String get runeSocketed => 'INCASTONATA';

  @override
  String get runeNotFound =>
      'Non ancora trovata — cade da boss, dungeon, gauntlet e spedizioni.';

  @override
  String get runeEquipFirst =>
      'Equipaggia un anello o un amuleto per incastonare questa runa.';

  @override
  String runeSocketInto(String name, Object cost) {
    return 'Incastona → $name  (🌀 $cost)';
  }

  @override
  String get runeBody =>
      'Incastona rune per potenziare permanentemente le tue abilità.\nOgni runa modifica una specifica abilità — aumentando danno, durata o ricarica.\nCosta Polvere Arcana ottenuta disincantando equipaggiamento, gemme e rune.';

  @override
  String get achTutorial =>
      'Hai sconfitto il tuo primo boss! 🏆 Gli obiettivi tengono traccia dei traguardi e ricompensano ZCoin e Frammenti — riscuotili qui e torna spesso.';

  @override
  String get bbLocked => 'TAGLIE DEI BOSS BLOCCATE';

  @override
  String get bbLockedSub =>
      'Raggiungi la fase 20 della campagna per iniziare a cacciare boss per le ricompense delle taglie.';

  @override
  String bbTitle(Object t) {
    return 'TAGLIE DEI BOSS  •  LIVELLO $t';
  }

  @override
  String get bbDesc =>
      'Uccidi ogni boss della campagna per la sua taglia. Raggiungi un nuovo livello per un nuovo set con ricompense maggiori.';

  @override
  String get bbNoBounties => 'Nessuna taglia disponibile.';

  @override
  String bbStageLv(Object n, Object lv) {
    return 'Fase Campagna $n  •  Lv $lv';
  }

  @override
  String bbSlain(String name, String detail) {
    return '$name ucciso!  $detail';
  }

  @override
  String bbStage(Object n) {
    return 'Fase $n';
  }

  @override
  String bbGearReward(String rarity) {
    return '🎁 Equipaggiamento $rarity';
  }

  @override
  String bestTotalKills(Object n) {
    return '$n uccisioni totali';
  }

  @override
  String get bestTypeMaxed => 'TIPO AL MASSIMO';

  @override
  String bestGoldBonus(Object pct) {
    return '+$pct% oro';
  }

  @override
  String get bestKilled => 'uccisi';

  @override
  String bestNextDmg(Object n) {
    return 'prossimo +1% danno a $n uccisioni';
  }

  @override
  String get lsTitle => 'ACCESSO GIORNALIERO';

  @override
  String get lsComeBack => 'Torna domani per la tua prossima ricompensa!';

  @override
  String lsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni',
      one: '$count giorno',
    );
    return '$_temp0';
  }

  @override
  String lsClaimReward(String label) {
    return 'RISCUOTI  $label';
  }

  @override
  String get lsFullCycle => 'CICLO COMPLETO DI 30 GIORNI';

  @override
  String lsDay(Object d) {
    return 'Giorno $d';
  }

  @override
  String get lsToday => 'OGGI';

  @override
  String get dashTitle => 'SCHEDA PERSONAGGIO';

  @override
  String get dashDailyReady => 'Sfida giornaliera pronta da riscuotere!';

  @override
  String get dashAbilityAfford =>
      'Potenziamento abilità acquistabile — visita ABILITÀ';

  @override
  String get dashPassiveAfford =>
      'Potenziamento passivo acquistabile — visita PASSIVE';

  @override
  String get dashEndlessAfford =>
      'Potenziamento Endless acquistabile — visita POTENZIAMENTI';

  @override
  String get dashNextAction => 'PROSSIMA AZIONE';

  @override
  String get dashIncomeSummary => 'RIEPILOGO GUADAGNI';

  @override
  String get dashIdleGold => 'Oro passivo';

  @override
  String get dashBattleKill => 'Battaglia/uccisione';

  @override
  String get dashExpeditions => 'Spedizioni';

  @override
  String get dashAchievementsNearby => 'OBIETTIVI VICINI';

  @override
  String dashDayLoginReward(Object day) {
    return 'RICOMPENSA ACCESSO GIORNO $day';
  }

  @override
  String dashExpReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spedizioni pronte da raccogliere!',
      one: '$count spedizione pronta da raccogliere!',
    );
    return '$_temp0';
  }

  @override
  String dashMercsIdle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mercenari inattivi — inviali in spedizione',
      one: '$count mercenario inattivo — invialo in spedizione',
    );
    return '$_temp0';
  }

  @override
  String get emTitle => 'MAESTRIA ELEMENTALE';

  @override
  String emShards(Object n) {
    return '$n Frammenti';
  }

  @override
  String get emUp => 'SU';

  @override
  String get spResetsMonthly => '📅 Si azzera ogni mese';

  @override
  String get spUnlockPremium =>
      'Sblocca il Pass Premium — 2× XP + traccia premium';

  @override
  String get spFree => 'GRATIS';

  @override
  String get spPremium => '👑 PREMIUM';

  @override
  String get spTier => 'Livello';

  @override
  String spClaimed(Object reward) {
    return '$reward riscossa';
  }

  @override
  String get spAllUnlocked => 'Tutti i livelli sbloccati — ottimo lavoro!';

  @override
  String spXpToTier(Object xp, Object next, Object tier) {
    return '$xp / $next XP al Livello $tier';
  }

  @override
  String spClaimedN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Riscosse $n ricompense',
      one: 'Riscossa 1 ricompensa',
    );
    return '$_temp0';
  }

  @override
  String get spNothingToClaim => 'Niente da riscuotere';

  @override
  String get euEchoes => 'Echi';

  @override
  String get euYourBalance => 'Il tuo saldo';

  @override
  String get euEchoesCap => 'ECHI';

  @override
  String get euTutorial =>
      'I giri di Gauntlet fanno guadagnare Echi 🔊 — spendili qui su potenziamenti permanenti al combattimento che non si azzerano mai. Sono alcuni dei bonus più potenti del gioco.';

  @override
  String get euPermanent =>
      'I potenziamenti sono permanenti per personaggio. I bonus si applicano in tutte le modalità di gioco.';

  @override
  String euForLv(Object n) {
    return 'per Lv $n';
  }

  @override
  String get euActive => 'ATTIVO';

  @override
  String get lbRefresh => 'Aggiorna';

  @override
  String get lbNoScores => 'Ancora nessun punteggio — sii il primo!';

  @override
  String get lbPersonalBest => 'Il tuo record personale';

  @override
  String get lbRank => 'RANGO';

  @override
  String get lbYou => 'TU';

  @override
  String get lbError => 'Impossibile caricare la classifica.';

  @override
  String get lbNotRanked => 'Non ancora in classifica';

  @override
  String get cmTitle => 'MODIFICATORI DI SFIDA';

  @override
  String get cmOptionalHandicaps => 'SVANTAGGI FACOLTATIVI';

  @override
  String get cmActive => 'Attivo: ';

  @override
  String get cmClear => 'CANCELLA';

  @override
  String get cmDesc =>
      'Attiva fino a un modificatore prima di entrare in Campagna o Dungeon. I modificatori rendono le battaglie più difficili ma aumentano le ricompense in frammenti per uccisione.';

  @override
  String cmEssence(Object pct) {
    return '+$pct% essenza';
  }

  @override
  String cmEnemyHp(Object mult) {
    return 'PV Nemico ×$mult';
  }

  @override
  String cmEnemyAtk(Object mult) {
    return 'ATK Nemico ×$mult';
  }

  @override
  String cmHeroHp(Object mult) {
    return 'PV Eroe ×$mult';
  }

  @override
  String get wClose => 'CHIUDI';

  @override
  String get battleLog => 'REGISTRO BATTAGLIA';

  @override
  String get buffDodge => 'SCHIVATA';

  @override
  String get buffStun => 'STORDIMENTO';

  @override
  String get dhPowerTip =>
      'Potere Medievale — punteggio combinato di tutti i tuoi potenziamenti,\nequipaggiamento, passive, prestigio, artefatti e alleati.';

  @override
  String dhHpTip(Object regen) {
    return 'Punti Vita — raggiungi lo 0 e perdi la battaglia.\nRigen: $regen PV/round';
  }

  @override
  String dhXpTip(Object xp, Object lv, Object next) {
    return 'Esperienza — raggiungi $xp per salire di livello.\nLivello $lv → $next';
  }

  @override
  String get dhNice => 'BENE';

  @override
  String get bspAbilities => 'ABILITÀ';

  @override
  String get bspMercs => 'MERCENARI';

  @override
  String get bspEnemyStun => 'STORDIMENTO Nemico';

  @override
  String get bspPassive => 'PASSIVA';

  @override
  String bspDescAtk(Object pct) {
    return 'Il tuo eroe infligge +$pct% danno per colpo.';
  }

  @override
  String bspDescArmor(Object pct) {
    return '+$pct% valore Classe Armatura — riduce il danno nemico in entrata.';
  }

  @override
  String get bspDescDodge =>
      'Il tuo eroe schiverà completamente il prossimo attacco nemico.';

  @override
  String bspDescAura(Object hp) {
    return 'Aura curativa — ripristina $hp PV all\'inizio di ogni round.';
  }

  @override
  String bspDescDot(Object dmg) {
    return 'Danno nel tempo — il nemico subisce $dmg danni ogni round.';
  }

  @override
  String get bspDescStun => 'Il nemico è stordito e salta il suo attacco.';

  @override
  String get baMercAbility => 'ABILITÀ MERCENARIO';

  @override
  String get tsCleared => 'COMPLETATO';

  @override
  String get sgFullyUpgraded => 'COMPLETAMENTE POTENZIATO';

  @override
  String sgNeedGold(Object cost) {
    return 'Servono $cost oro per potenziare';
  }

  @override
  String get fsVictory => 'VITTORIA';

  @override
  String get fsDefeat => 'SCONFITTA';

  @override
  String fsVs(String enemy, Object rounds) {
    return 'contro $enemy  ·  $rounds round';
  }

  @override
  String get fsAbilitiesUsed => 'ABILITÀ USATE';

  @override
  String get wnTitle => 'NOVITÀ';

  @override
  String get wnLatest => 'ULTIMA';

  @override
  String get zcShards => 'Frammenti';

  @override
  String get idbNoItem =>
      'Nessun oggetto equipaggiato — potenziamento diretto!';

  @override
  String get absTitle => 'PUNTEGGI DI CARATTERISTICA';

  @override
  String get absBanner =>
      'I Punteggi di Caratteristica sono potenziamenti permanenti acquistati con l\'oro.\nPotenzia qualsiasi punteggio liberamente — l\'oro è l\'unico requisito.';

  @override
  String get absMaxed => 'AL MASSIMO';

  @override
  String absNext(Object cost) {
    return 'Prossimo: $cost oro';
  }

  @override
  String absRankOf(Object rank, Object max) {
    return 'Grado $rank / $max';
  }

  @override
  String get bestUndiscovered =>
      'Uccidi questa creatura per rivelarne i segreti.';

  @override
  String shopAdOffer(Object n, Object left, Object max) {
    return 'Guadagna $n ZCoin per annuncio  •  $left/$max rimanenti';
  }

  @override
  String get shopLifetimeTitle => 'Patto Eterno';

  @override
  String get shopLifetimeTagline =>
      'Un acquisto. Tutti i vantaggi premium. Per sempre.';

  @override
  String get shopLifetimeBadge => 'MIGLIOR VALORE';

  @override
  String get shopLifetimeOwned => '✓ SBLOCCATO PER SEMPRE';

  @override
  String shopLifetimeBuy(Object price) {
    return 'SBLOCCA PER SEMPRE  ·  $price';
  }

  @override
  String get shopLifetimeIncludes => 'TUTTO INCLUSO';

  @override
  String get shopLifetimePerk1 =>
      'Tutti i vantaggi della Corona dell\'Ascendente';

  @override
  String get shopLifetimePerk2 => 'Velocità di combattimento 5×';

  @override
  String get shopLifetimePerk3 => '+100% generazione di risorse';

  @override
  String get shopLifetimePerk4 => '2× XP del Pass Stagionale';

  @override
  String get shopLifetimePerk5 => 'Ricompense Premium del Pass Stagionale';

  @override
  String get shopLifetimePerk6 => 'Accesso al Battle Sim';

  @override
  String get shopLifetimePerk7 => 'Nessun addebito ricorrente — mai';

  @override
  String get shopLifetimePerk8 => 'Auto-Campagna (gratis dalla fase 5)';

  @override
  String get ratingTitle => 'Ti stai divertendo con Zeta Idle?';

  @override
  String get ratingBody =>
      'Sei in avventura da un po\'! Se ti stai divertendo, una rapida valutazione aiuta davvero il gioco a crescere. 🙏';

  @override
  String get ratingLove => 'Lo adoro!';

  @override
  String get ratingMeh => 'Non proprio';

  @override
  String get saveHeroTitle => 'Salva il tuo eroe';

  @override
  String get saveHeroBody =>
      'Accedi con Google per eseguire il backup dei tuoi progressi sul cloud. Tieni al sicuro il tuo eroe e portalo su tutti i dispositivi — gratis, in un attimo.';

  @override
  String get saveHeroLater => 'Più tardi';

  @override
  String get saveHeroConfirm => 'Salva il mio eroe';

  @override
  String get saveHeroSynced => 'Progressi salvati sul cloud.';

  @override
  String get saveHeroFailed => 'L\'accesso non è stato completato.';

  @override
  String get firstStepsTitle => 'PRIMI PASSI';

  @override
  String get firstStepsSubtitle =>
      'Completa questi per imparare le basi e aggiudicarti uno Scrigno Raro.';

  @override
  String get firstStepsWinBattle => 'Vinci la tua prima battaglia';

  @override
  String get firstStepsReachStage3 => 'Raggiungi la Fase 3';

  @override
  String get firstStepsFirstBoss => 'Sconfiggi il tuo primo boss';

  @override
  String get firstStepsReachStage10 => 'Raggiungi la Fase 10';

  @override
  String get firstStepsCapstone => 'Riscuoti il tuo Scrigno Raro';

  @override
  String get firstStepsClaim => 'RISCUOTI';

  @override
  String get firstStepsClaimed => 'Riscosso';

  @override
  String get firstStepsInProgress => 'In corso';

  @override
  String get firstStepsLocked => 'Bloccato';
}
