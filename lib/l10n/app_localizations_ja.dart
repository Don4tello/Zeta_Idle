// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get ccForgeYourLegend => '伝説を刻め';

  @override
  String get ccNameYourWarrior => '— 戦士に名を —';

  @override
  String get ccDefaultHeroName => '守護者';

  @override
  String get ccQuickStart => 'クイックスタート';

  @override
  String get ccQuickStartHint => 'おすすめのヒーローですぐに始める';

  @override
  String get ccChooseClassAndRace => 'クラスと種族を選択';

  @override
  String get ccChooseYourClass => 'クラスを選択';

  @override
  String get ccSelectYourPath => '— 進む道を選べ —';

  @override
  String get ccChooseRace => '種族を選択';

  @override
  String get ccSelectAClass => 'クラスを選択';

  @override
  String get ccRecommendedForBeginners => '★ 初心者におすすめ';

  @override
  String get ccComplexity => '複雑さ';

  @override
  String get ccChooseYourRace => '種族を選択';

  @override
  String get ccHeritageDefinesYou => '— 血筋が君を形作る —';

  @override
  String get ccBeginYourJourney => '旅を始める';

  @override
  String get ccSelectARace => '種族を選択';

  @override
  String get ccNameNotAllowed => '別の名前を選んでください——その名前は使えません。';

  @override
  String get csSelectCharacter => '— キャラクターを選択 —';

  @override
  String get csNewCharacter => '新規キャラクター';

  @override
  String get csSwipeToDelete => 'キャラクターを左にスワイプで削除';

  @override
  String csDeleteTitle(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get csDeleteBody => '本当によろしいですか？一度削除すると復元できません。';

  @override
  String get csCancel => 'キャンセル';

  @override
  String get csDelete => '削除';

  @override
  String get csLockedSlot => 'ロック中のスロット';

  @override
  String get navHero => 'ヒーロー';

  @override
  String get navPlay => 'プレイ';

  @override
  String get navInventory => 'インベントリ';

  @override
  String get navShop => 'ショップ';

  @override
  String get navGuild => 'ギルド';

  @override
  String get modeCampaign => 'キャンペーン';

  @override
  String get modeDungeon => 'ダンジョン';

  @override
  String get modeBossRush => 'ボスラッシュ';

  @override
  String get modeTowerAscension => 'タワーアセンション';

  @override
  String get modeGauntlet => 'ガントレット';

  @override
  String get modePvp => 'PVP';

  @override
  String get modeChallenges => 'チャレンジ';

  @override
  String get modeEvents => 'イベント';

  @override
  String get modeExpedition => '遠征';

  @override
  String get modeDaily => 'デイリー';

  @override
  String get modeBounties => '賞金首';

  @override
  String get modeQuests => 'クエスト';

  @override
  String get badgeNew => 'NEW';

  @override
  String get lootLog => '戦利品ログ';

  @override
  String get noLootYet => '戦利品はまだない——何かと戦おう！';

  @override
  String get welcomeBack => 'おかえりなさい！';

  @override
  String awayFor(String time) {
    return '$timeの間、離れていました。';
  }

  @override
  String awayForCapped(int hours) {
    return '$hours時間以上離れていました——放置報酬は上限分を表示します。';
  }

  @override
  String rewardGold(String amount) {
    return '+$amount ゴールド';
  }

  @override
  String rewardXp(String amount) {
    return '+$amount 経験値';
  }

  @override
  String rewardShards(String amount) {
    return '+$amount かけら';
  }

  @override
  String expeditionsReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '遠征が$count件準備完了！',
      one: '遠征が$count件準備完了！',
    );
    return '$_temp0';
  }

  @override
  String get comebackBonus => '復帰ボーナス：';

  @override
  String get idleIncomeCollected => '休んでいる間に放置収入を回収しました。';

  @override
  String get claim => '受け取る';

  @override
  String get milestone => 'マイルストーン';

  @override
  String get welcomeBackCaps => 'おかえりなさい！';

  @override
  String get missedYou => '寂しかったよ！離れていた分のボーナスだ：';

  @override
  String get newSystemUnlocked => '新システム解放';

  @override
  String get gotIt => '了解';

  @override
  String get welcomeFightTitle => '戦え！';

  @override
  String get welcomeFightBody =>
      'プレイタブへ行き、キャンペーンでステージカードをタップして最初の戦いを始めよう。敵が倒れるまで攻撃を続けろ！';

  @override
  String get welcomeIdleTitle => '放置でゴールドを稼ぐ';

  @override
  String get welcomeIdleBody =>
      'ヒーローは戦っていない間も毎分自動でゴールドを稼ぐ。ヒーロータブのゴールドバーが満ちていくのを見よう。';

  @override
  String get welcomeStrongerTitle => '強くなる';

  @override
  String get welcomeStrongerBody =>
      'アップグレードでゴールドを使ってステータスを上げよう。永続ボーナスはパッシブ、強力な戦闘スキルはアビリティで。';

  @override
  String get welcomeExploreTitle => '探索';

  @override
  String get welcomeExploreBody =>
      'キャンペーンは手作りの100ステージを進む。タワーアセンションでは永遠にかけらを稼げる。ダンジョンはアイテムドロップとボス戦のあるローグライトな走破だ。進むにつれて新モードが解放される。';

  @override
  String get navBack => '戻る';

  @override
  String get navNext => '次へ';

  @override
  String get startPlaying => 'プレイを始める';

  @override
  String get settingsLanguage => '言語';

  @override
  String get settingsLanguageSystem => 'システム既定';

  @override
  String get commonCancel => 'キャンセル';

  @override
  String get commonContinue => '続ける';

  @override
  String heroFalls(String name) {
    return '$name 敗北';
  }

  @override
  String get battleGrowStronger => '再挑戦の前に強くなろう。';

  @override
  String get battleBackToHero => 'ヒーローへ戻る';

  @override
  String get defeatEndlessTitle => 'エンドレスモード';

  @override
  String get defeatEndlessHint => '自分のペースで経験値とゴールドを稼ぐ';

  @override
  String get defeatDungeonHint => 'かけらとアイテムを稼ぐ';

  @override
  String get defeatGauntletHint => 'アップグレード用のエコーを稼ぐ';

  @override
  String get defeatDailyTitle => 'デイリーチャレンジ';

  @override
  String get defeatDailyHint => '進行度に応じて報酬を受け取る';

  @override
  String battleTierUnlocked(int tier) {
    return 'ティア$tier 解放';
  }

  @override
  String get battleCampaignCleared => 'キャンペーン制覇';

  @override
  String battleTierUnlockedBody(int tier) {
    return 'オメガが斃れた。キャンペーンはティア$tierで再開する——より手強い敵、より良い戦利品。\n\nレベル、パラゴン、装備、通貨は全て引き継がれる。何もリセットされない。';
  }

  @override
  String get battleCampaignClearedBody =>
      '最高ティアでオメガが斃れた。君は頂点に到達した——戦利品とパラゴンポイントを求めて稼ぎ続けよう。';

  @override
  String get battleSwitchTiersHint => 'ティアはキャンペーンのヘッダーからいつでも切り替えられる。';

  @override
  String get battleRetreat => '撤退';

  @override
  String get battleLastFightSummary => '直前の戦闘の要約';

  @override
  String get battleResume => '再開';

  @override
  String get battlePause => '一時停止';

  @override
  String get battleAutoCampaignLocked => 'オートキャンペーン — スピードブースト／プレミアムパス';

  @override
  String get battleAutoCampaignOn => 'オートキャンペーン：ON';

  @override
  String get battleAutoCampaignOff => 'オートキャンペーン：OFF';

  @override
  String get battleNoFightYet => 'まだ戦闘が終了していません。';

  @override
  String get battleAutoCampaignPerk => 'オートキャンペーンはスピードブースト／プレミアムパスの特典です。';

  @override
  String get battleNoActiveBattle => '進行中の戦闘なし';

  @override
  String get battleVictory => '勝利！';

  @override
  String get battleBossDefeated => 'ボス撃破';

  @override
  String get battleNewContentUnlocked => '新コンテンツ解放';

  @override
  String get battleClassQuestlineUnlocked => 'クラスクエストライン解放';

  @override
  String battleClassQuestlineBody(String className) {
    return '$classNameの道が始まる。5つのクエストを達成してアルティメットアビリティを解放しよう。';
  }

  @override
  String battleRewardGold(String amount) {
    return '+$amount ゴールド';
  }

  @override
  String battleRewardXp(String amount) {
    return '+$amount 経験値';
  }

  @override
  String battleRewardShards(String amount) {
    return '+$amount かけら';
  }

  @override
  String battleAbilityUnlocked(String name) {
    return 'アビリティ解放：$name';
  }

  @override
  String get battleAddedToBag => 'バッグに追加';

  @override
  String get battleFight => '戦う  (−1 ⚡)';

  @override
  String get battleSpeedBoostTitle => '2× スピードブースト';

  @override
  String battleSpeedBoostBody(int cost, int have) {
    return '7日間、戦闘速度2×を解放しますか？\n\n費用：$cost Zコイン\n所持Zコイン：$have';
  }

  @override
  String get battlePurchase => '購入';

  @override
  String get battleNotEnoughZcoins => 'Zコインが足りません！';

  @override
  String get battleArtifactFound => 'アーティファクト発見！';

  @override
  String battleRoundsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り$countラウンド',
      one: '残り$countラウンド',
    );
    return '$_temp0';
  }

  @override
  String get commonOk => 'OK';

  @override
  String get campaignDifficultyTier => '難易度ティア';

  @override
  String get campaignDifficultyTierTooltip => '難易度ティア';

  @override
  String get campaignTierSelectorBody =>
      'ティアが高いほど敵は手強く、戦利品も良くなる（レアリティ、セット、アーティファクト）。下げても永続的な力は全て保たれる——変わるのは相手と落ちる戦利品だけだ。';

  @override
  String get campaignTierNormal => 'ティア0 — ノーマル';

  @override
  String campaignTierN(int tier) {
    return 'ティア$tier';
  }

  @override
  String get campaignTierBaseDesc => '基本の敵・基本の戦利品・マジックファインドなし';

  @override
  String campaignTierScaledDesc(int hp, int atk) {
    return '敵 +$hp% HP・+$atk% ATK';
  }

  @override
  String campaignTierMagicFind(int mf) {
    return '✦ +$mf% マジックファインド（高レアリティ、セット、アーティファクト）';
  }

  @override
  String get campaignLeaderboardTooltip => 'キャンペーンのリーダーボード';

  @override
  String get campaignTutorial =>
      'キャンペーンはステージごとに進む。各ボスを倒して次を解放しよう。最後のボスを倒すと次の難易度ティアが解放される——キャンペーンはより手強く再開し、戦利品も良くなり、君の力は引き継がれる。';

  @override
  String campaignEnergyRecharge(String time) {
    return '$time後に+1';
  }

  @override
  String campaignEnergyRefill(int amount, int left) {
    return '補充 +$amount  （無料残り$left回）';
  }

  @override
  String get campaignBuy => '購入 ';

  @override
  String get campaignEnergyEmptyTutorial =>
      'エネルギー切れ！⚡ 5分ごとに1回復する。上の+10ボタンで毎日3回無料補充。または💎50Zコインで+20エネルギーを購入。';

  @override
  String get campaignStageMap => 'ステージマップ  •  ✓ノードをタップで再挑戦';

  @override
  String get campaignNoEnergyRefill => 'エネルギーなし！回復を待とう。';

  @override
  String campaignSimulateStage(int stage) {
    return '⚡ ステージ$stageをシミュレート';
  }

  @override
  String campaignEnergyAvailable(int count) {
    return '利用可能エネルギー：$count';
  }

  @override
  String get campaignSimInfo => '戦闘は即座に実行される。戦利品は直接バッグに入る。';

  @override
  String campaignSimAll(int count) {
    return '全て（$count）';
  }

  @override
  String campaignSimResultTitle(int stage, int count) {
    return 'ステージ$stage — $count回シミュレート';
  }

  @override
  String get campaignSimGold => '💰 ゴールド';

  @override
  String get campaignSimXp => '✦ 経験値';

  @override
  String campaignItemsDropped(int count) {
    return 'ドロップしたアイテム（$count）：';
  }

  @override
  String get campaignNoItemsDropped => '今回アイテムのドロップはなし。';

  @override
  String get campaignNotEnoughEnergy => 'エネルギーが足りません！';

  @override
  String get campaignMapFight => '⚔  戦う (−1 ⚡)';

  @override
  String get campaignSimRequiresPremium => 'プレミアムパスの購読が必要です';

  @override
  String get campaignBossEncounter => 'ボス遭遇';

  @override
  String get campaignDismiss => '[ 閉じる ]';

  @override
  String campaignPerfectStages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'パーフェクトステージ$count',
      one: 'パーフェクトステージ$count',
    );
    return '$_temp0';
  }

  @override
  String campaignNextMilestone(int next) {
    return '• 次のマイルストーンは$next（+ミスリル +Zコイン）';
  }

  @override
  String get campaignAllMilestones => '• 全マイルストーン達成！';

  @override
  String get hubWhatsNew => '新着情報';

  @override
  String get hubLootLog => '戦利品ログ';

  @override
  String get hubSettings => '設定';

  @override
  String get hubChange => '変更';

  @override
  String get hubHeroMenu => 'ヒーローメニュー';

  @override
  String get hubJoinDiscord => 'Discordに参加';

  @override
  String get hubVisitReddit => 'r/zeta_idleを見る';

  @override
  String hubCouldNotOpen(String url) {
    return '$urlを開けませんでした';
  }

  @override
  String get hubLocked => 'ロック中';

  @override
  String get hubGroupCharacter => 'キャラクター';

  @override
  String get hubGroupProgression => '進行';

  @override
  String get hubGroupCollection => 'コレクション';

  @override
  String get hubGroupRecords => '記録';

  @override
  String get hubBlurbCharacter => '君のビルドと力';

  @override
  String get hubBlurbProgression => 'エンドゲームシステム';

  @override
  String get hubBlurbCollection => '仲間と図鑑';

  @override
  String get hubBlurbRecords => '目標と内訳';

  @override
  String get hubSheet => 'シート';

  @override
  String get hubScores => 'スコア';

  @override
  String get hubAbilities => 'アビリティ';

  @override
  String get hubPassives => 'パッシブ';

  @override
  String get hubSpecialize => '専門化';

  @override
  String get hubParagon => 'パラゴン';

  @override
  String get hubUpgrades => 'アップグレード';

  @override
  String get hubAscend => 'アセンド';

  @override
  String get hubMastery => 'マスタリー';

  @override
  String get hubPets => 'ペット';

  @override
  String get hubMercs => '傭兵';

  @override
  String get hubBestiary => 'ベスティアリー';

  @override
  String get hubCodex => 'コーデックス';

  @override
  String get hubArmory => '武具庫';

  @override
  String get hubAchievements => '実績';

  @override
  String get hubBonuses => 'ボーナス';

  @override
  String get auShards => 'かけら';

  @override
  String get auRespecTitle => 'アビリティを振り直しますか？';

  @override
  String auRespecBody(int cost) {
    return '全アビリティのランクとマイルストーン選択をリセットします。\n使用したかけらは全て返還されます。\n\n費用：$cost Zコイン';
  }

  @override
  String auRespecConfirm(int cost) {
    return '振り直し（$cost ZC）';
  }

  @override
  String get auRespec => '振り直し';

  @override
  String get auTutorial => 'かけら◆を獲得した——ここで使って、毎回の戦闘で自動発動するクラスアビリティを解放・強化しよう。';

  @override
  String get auIntro =>
      'かけらを使ってアビリティを強化しよう。マイルストーンはランク5、10、15。ランク15の後にティアアップ——各ティアは難易度ティアとともに解放される。';

  @override
  String get auTitle => 'アビリティアップグレード';

  @override
  String get auMaxTier => '最大ティア  ✦';

  @override
  String auTierLockedLabel(int tier, int req) {
    return 'ティア$tier  —  難易度ティア$reqが必要';
  }

  @override
  String get auAscension => 'アセンション';

  @override
  String auTierUnlocked(int cap) {
    return 'ティア$cap解放';
  }

  @override
  String auAscFullyAscended(int pct) {
    return '完全アセンド  ·  +$pct% アビリティ威力';
  }

  @override
  String auAscTierLocked(int cur, int next) {
    return '+$cur% 威力  ·  難易度ティア$next（転生）を解放してさらにアセンド';
  }

  @override
  String auAscUpgrade(int cur, int next, int cost) {
    return '+$cur%  →  +$next% 威力  ·  $cost ✦ パラゴン';
  }

  @override
  String auAscYouHave(int have) {
    return '  （所持$have）';
  }

  @override
  String get auMax => '最大';

  @override
  String get auLocked => 'ロック中';

  @override
  String auAscendBtn(int cost) {
    return 'アセンド  $cost ✦';
  }

  @override
  String get auUltimate => 'アルティメット';

  @override
  String auUnlocksLv(int lv) {
    return 'レベル$lvで解放';
  }

  @override
  String get auFinishQuestline => '🔒 クラスクエストラインを完了して解放';

  @override
  String auReachLevel(int lv, int cur) {
    return 'レベル$lvに到達  （現在：Lv $cur）';
  }

  @override
  String auCompleteQuests(String className, int claimed) {
    return '$classNameクラスクエストを5つ全て達成  （$claimed / 5）';
  }

  @override
  String get auTrackQuests => 'クエストはクエストタブで確認できる。';

  @override
  String get auChoose => '選択';

  @override
  String get setTitle => '設定';

  @override
  String get setSave => '保存';

  @override
  String get setLoad => '読込';

  @override
  String get setReset => 'リセット';

  @override
  String get setOpen => '開く';

  @override
  String get setView => '表示';

  @override
  String get setEmail => 'メール';

  @override
  String get setConfirm => '確定';

  @override
  String get setSecAccount => 'アカウント';

  @override
  String get setSecPromo => 'プロモコード';

  @override
  String get setSecAudio => '音声';

  @override
  String get setSecHaptics => '振動';

  @override
  String get setSecNotifications => '通知';

  @override
  String get setSecDisplay => '表示';

  @override
  String get setSecStats => '統計';

  @override
  String get setSecAutoLoot => 'オート戦利品';

  @override
  String get setSecBattle => '戦闘';

  @override
  String get setSecDailyReset => 'デイリーリセット';

  @override
  String get setSecSave => 'セーブ';

  @override
  String get setSecDanger => '危険区域';

  @override
  String get setSecHelp => 'ヘルプ';

  @override
  String get setSecAbout => '情報';

  @override
  String get setManage => '管理';

  @override
  String get setSignIn => 'サインイン';

  @override
  String get setHeroName => 'ヒーロー名';

  @override
  String setRename(int cost) {
    return '改名（$cost 🪙）';
  }

  @override
  String get setPromoHint => 'コードはお持ちですか？ここで引き換えて報酬を受け取ろう。';

  @override
  String get setRedeem => '引き換え';

  @override
  String get setSoundEffects => '効果音';

  @override
  String get setBackgroundMusic => 'BGM';

  @override
  String get setVolume => '音量';

  @override
  String get setVibration => 'バイブレーション';

  @override
  String get setReminders => 'リマインダー';

  @override
  String get setDamageNumbers => 'ダメージ数値';

  @override
  String get setReducedParticles => 'パーティクル削減';

  @override
  String get setTotalPlaytime => '総プレイ時間';

  @override
  String get setAutoSalvage => 'オート分解';

  @override
  String get setAutoEquip => 'オート装備アップグレード';

  @override
  String get setAutoEquipSub => '現在の装備より良いアイテムを自動で装備する';

  @override
  String get setBattleSpeed => '戦闘速度';

  @override
  String get setAutoCampaign => 'オートキャンペーン';

  @override
  String get setResetTime => 'リセット時刻';

  @override
  String get setCloudSave => 'クラウドセーブ';

  @override
  String get setCloudSaveSub => '進行度をクラウドに同期する';

  @override
  String get setCloudSaveComplete => 'クラウドセーブ完了。';

  @override
  String get setLoadCloud => 'クラウドから読込';

  @override
  String get setLoadCloudSub => 'ローカルセーブをクラウドデータで上書きする';

  @override
  String get setResetProgress => '進行度をリセット';

  @override
  String get setResetProgressSub => 'このスロットの全セーブデータを削除する。取り消せません。';

  @override
  String get setKnowledgeBase => 'ナレッジベース';

  @override
  String get setKnowledgeBaseSub => 'キーワード、システム、通貨の解説';

  @override
  String get setTagline => 'ダークな中世放置RPG。';

  @override
  String get setAboutHero => 'ヒーロー';

  @override
  String get setAboutClass => 'クラス';

  @override
  String get setAboutLevel => 'レベル';

  @override
  String get setAboutPrestige => 'プレステージ';

  @override
  String get setAboutAchievements => '実績';

  @override
  String get setAboutDeveloper => '開発者';

  @override
  String get setAboutContact => '連絡先';

  @override
  String get setPrivacy => 'プライバシーポリシー';

  @override
  String get setPrivacySub => 'データの取り扱いについて';

  @override
  String get setReportBug => 'バグ報告／フィードバック';

  @override
  String get setReportBugSub => 'メールしてください——端末情報は自動で付加されます';

  @override
  String get setReplayTips => 'ヒントを再表示';

  @override
  String get setReplayTipsSub => 'ゲーム内チュートリアルのヒントを再び表示する';

  @override
  String get setTipsReset => 'チュートリアルのヒントをリセットしました——探索すると再び表示されます。';

  @override
  String get setRenameHeroTitle => 'ヒーローを改名';

  @override
  String get setHeroNameHint => 'ヒーロー名を入力';

  @override
  String setRenameCost(int cost, int have) {
    return '費用：$cost 🪙   （所持$have）';
  }

  @override
  String setRenameNotEnough(int cost) {
    return 'Zコインが足りません——改名には$cost 🪙が必要です。';
  }

  @override
  String get setNoEmailApp =>
      'メールアプリが見つかりません。razorintegrations@gmail.com までご連絡ください';

  @override
  String get setDailyResetTitle => 'デイリーリセット時刻';

  @override
  String get setDailyResetHint => 'デイリー上限がリセットされる時刻を選んでください。';

  @override
  String get setDailyResetWarning => '警告：これは年に1回しか変更できません。';

  @override
  String get setLoadCloudTitle => 'クラウドから読み込みますか？';

  @override
  String get setLoadCloudBody =>
      'ローカルセーブをクラウドデータで上書きします。まだ同期していないローカルの進行度は失われます。';

  @override
  String get setResetAllTitle => '全進行度をリセットしますか？';

  @override
  String get setResetAllBody =>
      '全ての進行度、ゴールド、アイテム、プレステージレベル、実績が永久に削除されます。この操作は取り消せません。';

  @override
  String get setNewHeroName => '新しいヒーロー名：';

  @override
  String get setGoogleAccount => 'Googleアカウント';

  @override
  String get setSignInGoogle => 'Googleでサインイン';

  @override
  String get setSignedIn => 'サインイン済み';

  @override
  String get setSyncSaves => '端末間でセーブを同期';

  @override
  String get setEnterCode => 'コードを入力';

  @override
  String get setOff => 'オフ';

  @override
  String get setOffCaps => 'オフ';

  @override
  String get setHidden => '非表示';

  @override
  String get setVibrationOn => 'クリティカル、レベルアップ、勝利、報酬時に振動';

  @override
  String get setRemindersOn => '離れている間に「戻ってきて」通知を受け取る';

  @override
  String get setDamageOn => '戦闘中に数値をフロート表示';

  @override
  String get setParticlesOn => '背景エフェクトを減らす（パフォーマンス向上）';

  @override
  String get setParticlesOff => 'フルエフェクト';

  @override
  String get setSalvageOff => 'タップしてドロップ品のオート分解を有効化';

  @override
  String setSalvageOn(String tier) {
    return '$tier以下を自動分解';
  }

  @override
  String get setAutoCampaignOnSub => 'バックグラウンドで自動的にキャンペーン戦闘を行う';

  @override
  String get setAutoCampaignLockedSub => '🔒 スピードブースト／プレミアムパス購読者限定';

  @override
  String setResetTimeOn(String time) {
    return 'デイリー上限は$timeにリセット。タップで変更（年1回）。';
  }

  @override
  String setResetTimeLocked(String time) {
    return '$timeにリセット · 今年はすでに変更済み。';
  }

  @override
  String get guildTitle => 'ギルド';

  @override
  String get guildJoinTitle => 'ギルドに参加';

  @override
  String get guildJoinBlurb => 'ギルドはパッシブボーナス、週ごとのボスチャレンジ、限定報酬のあるギルドショップを提供する。';

  @override
  String get guildCreate => 'ギルドを作成';

  @override
  String get guildPublic => '公開ギルド';

  @override
  String get guildNoGuilds => 'ギルドが見つかりません。最初の一つを作ろう！';

  @override
  String get guildCreateTitle => 'ギルドを作成';

  @override
  String get guildNameLabel => 'ギルド名';

  @override
  String get guildDescLabel => '説明（任意）';

  @override
  String get guildCreateBtn => '作成';

  @override
  String get guildTabInfo => '情報';

  @override
  String get guildTabCastle => '城';

  @override
  String get guildTabBoss => 'ボス';

  @override
  String get guildTabWar => '戦争';

  @override
  String get guildTabChat => 'チャット';

  @override
  String get guildTabShop => 'ショップ';

  @override
  String guildCastleTier(int tier) {
    return '城 — ティア$tier / 10';
  }

  @override
  String guildProgressTier(int tier) {
    return 'ティア$tierへの進行';
  }

  @override
  String guildCpProgress(int cp, int cap) {
    return '$cp / $cap CP';
  }

  @override
  String guildNext(String headline) {
    return '次：$headline';
  }

  @override
  String get guildCitadelComplete => '要塞完成——城が完全に築かれた！';

  @override
  String get guildContributeGold => 'ゴールドを寄付';

  @override
  String guildContributeInfo(String rate, int cap) {
    return 'ゴールドを建設ポイント（CP）に変換する。レート：$rateゴールド = 1 CP。1日あたり最大$cap CPまで追加できる。';
  }

  @override
  String get guildActiveBenefits => '有効な城の恩恵';

  @override
  String get guildContributeHint => '寄付して城を高め、恩恵を解放しよう。';

  @override
  String guildCastleAdvanced(int tier) {
    return '🏰 城がティア$tierに昇格した！';
  }

  @override
  String get guildCapReached => '本日の建設上限に達した——明日また来よう！';

  @override
  String guildLevelMembers(int lvl, int m, int max) {
    return 'レベル$lvl  •  $m/$maxメンバー';
  }

  @override
  String guildBonusGold(int pct) {
    return '+$pct% ゴールド';
  }

  @override
  String guildBonusXp(int pct) {
    return '+$pct% 経験値';
  }

  @override
  String guildBonusIdle(int pct) {
    return '+$pct% 放置';
  }

  @override
  String guildXpProgress(int xp, int max) {
    return '$xp/$max 経験値';
  }

  @override
  String get guildDonate1000 => '1000ゴールドを寄付';

  @override
  String get guildDonateReward => '→ ギルド経験値 + 🪙';

  @override
  String get guildPerks => '特典';

  @override
  String guildLockedPerk(int lvl, String name, String desc) {
    return '🔒 Lv$lvl：$name — $desc';
  }

  @override
  String get guildMembers => 'メンバー';

  @override
  String guildMemberLine(int lvl, String cls, String role, int d) {
    return 'Lv$lvl $cls  •  $role  •  寄付：${d}g';
  }

  @override
  String get guildLeave => 'ギルドを脱退';

  @override
  String get guildNoBoss => '今週のボスはいません。';

  @override
  String get guildWeeklyBoss => '☠ 週間ギルドボス';

  @override
  String guildBossHp(int hp, int max) {
    return '$hp / $max HP';
  }

  @override
  String get guildDefeated => '✓ 撃破';

  @override
  String guildBossRewardMsg(Object rank, Object gc, Object gold) {
    return '🏆 先週のボス：ランク#$rank — +$gcギルドコイン、+$goldゴールド';
  }

  @override
  String get guildClaimBossReward => '🏆 先週のボス報酬を受け取る';

  @override
  String guildAttempts(int rem, int max) {
    return '挑戦回数：$rem / $max';
  }

  @override
  String get guildNoAttempts => '挑戦回数なし';

  @override
  String get guildChallengeBoss => '⚔ ボスに挑戦';

  @override
  String get guildDamageRanking => 'ダメージランキング';

  @override
  String guildDmg(int dmg) {
    return '$dmg ダメージ';
  }

  @override
  String get guildWarStandings => '戦争順位';

  @override
  String guildWarRecord(int w, int l) {
    return '君の戦績：$w勝–$l敗';
  }

  @override
  String get guildWeeklyWar => '週間ギルド戦争';

  @override
  String get guildWarBlurb =>
      '準備期間（月〜火）に参加しよう。水〜金は戦争アタックを使ってライバルのチャンピオンと戦い、ギルドのためにポイントを稼ぐ。土〜日はランク報酬を受け取る。';

  @override
  String get guildEnlistedBattle => '⚔ 参加完了！今すぐ戦争アタックを使おう。';

  @override
  String get guildEnlistedPrep => '⚔ 参加完了！水〜金に戻って戦おう。';

  @override
  String get guildEnlist => 'ギルドを参加登録';

  @override
  String get guildWarEndedWait => '戦争終了 — 来週を待とう';

  @override
  String guildScoreYou(String name) {
    return '$name（君）';
  }

  @override
  String get guildLeads => '🏆 君のギルドがリード中！';

  @override
  String get guildBehind => '⚠ 君のギルドは劣勢——戦え！';

  @override
  String guildFightForGuild(int c, int max) {
    return '⚔ ギルドのために戦う  （$c/$max）';
  }

  @override
  String get guildNoWarAttacks => '本日の戦争アタックは残りなし';

  @override
  String get guildWarRefresh => '戦争アタックはバトル期間中、毎日補充される。';

  @override
  String get guildWarVictory => '🏆 勝利！';

  @override
  String get guildWarOver => '戦争終了。';

  @override
  String guildWarRewardMsg(String result, Object gc, Object gold) {
    return '$result +$gcギルドコイン、+$goldゴールド';
  }

  @override
  String get guildRewardsClaimed => '報酬受取済み';

  @override
  String get guildClaimWarRewards => '戦争報酬を受け取る';

  @override
  String get guildWarBattleSoon => 'バトルは水曜日に始まる——戻って戦おう！';

  @override
  String get guildCoinsLabel => 'ギルドコイン';

  @override
  String guildListLine(int lvl, int m, int max) {
    return 'Lv$lvl  •  $m/$maxメンバー';
  }

  @override
  String get guildJoin => '参加';

  @override
  String get guildFull => '満員';

  @override
  String get guildBossTitle => 'ギルドボス';

  @override
  String get guildBossWin => '✦ ボス撃破！';

  @override
  String get guildBossLose => '💀 敗北';

  @override
  String guildTotalDamage(int d) {
    return '与えた総ダメージ：$d';
  }

  @override
  String get guildReturn => 'ギルドへ戻る';

  @override
  String guildCpAmount(int cp) {
    return '+$cp CP';
  }

  @override
  String guildGoldCost(String gold) {
    return '${gold}g';
  }

  @override
  String get forgeSalvageTooltip =>
      'アイテムを破壊してかけら（◆）を回収する。\n• コモン → 3 ◆\n• レア → 8 ◆\n• エピック → 20 ◆\n• レジェンダリー → 60 ◆\n• セット → 100 ◆';

  @override
  String get forgeUpgradeTooltip =>
      'アイテムを+0から+10へ強化する。\n各ティアで全ステータスが8%上昇。\n+5と+10でアイテムに称号の接頭辞が付く。\nティアごとにゴールドとかけらを消費。';

  @override
  String get forgeTitle => 'フォージ';

  @override
  String get forgeSalvage => '分解';

  @override
  String get forgeUpgrade => '強化';

  @override
  String get forgeSlot => 'スロット';

  @override
  String get forgeFrom => '元  ';

  @override
  String forgeForged(String name, String label) {
    return '鍛造完了：$name（$label）！';
  }

  @override
  String get forgeSalvageRates => '分解レート';

  @override
  String forgeSalvageBtn(int n, int s) {
    return '分解  $n  (+$s ◆)';
  }

  @override
  String get forgeBagEmpty => 'バッグは空です。';

  @override
  String forgeBag(int n) {
    return 'バッグ  （$nアイテム）';
  }

  @override
  String forgeSalvaged(int earned) {
    return '分解：+$earned ◆';
  }

  @override
  String forgeTimesN(int n) {
    return ' ×$n';
  }

  @override
  String get forgeTimesRandom => '  ×1（ランダム）';

  @override
  String get forgeMasterForger => '鍛造の達人';

  @override
  String get forgeSelected => '選択中';

  @override
  String forgeSelectedCount(int selected, int needed) {
    return '$selected / $needed';
  }

  @override
  String get forgeArcaneDust => '秘術の塵';

  @override
  String get forgeGemType => '宝石タイプ';

  @override
  String forgeGemWeaponDesc(Object pct, String type) {
    return '⚔ 武器：+$pct% $typeダメージ';
  }

  @override
  String forgeGemArmorDesc(Object pct, String type) {
    return '🛡 防具：+$pct% $type耐性';
  }

  @override
  String get forgeTier => 'ティア';

  @override
  String forgeGemBagFull(int n, int max) {
    return '宝石バッグ満杯（$n/$max）';
  }

  @override
  String forgeNeedMore(int n) {
    return 'あと$n個必要 💠';
  }

  @override
  String forgeCraft(int cost) {
    return '✦  作成  $cost 💠';
  }

  @override
  String forgePreviewWeapon(String effect) {
    return '⚔ 武器：$effect';
  }

  @override
  String forgePreviewArmor(String effect) {
    return '🛡 防具：$effect';
  }

  @override
  String forgeToCraft(int cost) {
    return '作成に$cost 💠';
  }

  @override
  String forgeGemBag(int n, int max) {
    return '宝石バッグ  （$n/$max）';
  }

  @override
  String get forgeTapGem => '宝石をタップしてアイテムにはめ込む';

  @override
  String get forgeNoGems => 'まだ宝石を作成していません。上で作ろう！';

  @override
  String get forgeHowGems => '宝石の仕組み';

  @override
  String get forgeGemsInfo =>
      '• 各宝石は二役——同じ宝石が武器では属性ダメージ、防具／装飾品では属性耐性を与える。\n• 宝石のかけらは戦闘のキル（25%の確率）とボスから落ちる。\n• 各アイテムはソケットに宝石を1つ持てる。\n• このバッグから、またはインベントリ画面から宝石をはめ込める。\n• 宝石を交換または取り外すと古いものは破壊される。';

  @override
  String get forgeNoItemsSocket => 'はめ込めるアイテムがありません。';

  @override
  String forgeSocketGem(String name) {
    return '$nameをはめ込む';
  }

  @override
  String get forgeChooseItem => 'この宝石をはめ込むアイテムを選んでください。';

  @override
  String get forgeReplaceGem => '宝石を交換しますか？';

  @override
  String forgeReplaceBody(String old, String gnew) {
    return '$oldは破壊され、$gnewに置き換わります。この操作は取り消せません。';
  }

  @override
  String get forgeReplace => '交換';

  @override
  String get forgeUpgradeInfo =>
      'アイテムを+0から+10へ強化する。各ティアで全ステータスが8%上昇。\n+5でアイテムに「精製」の接頭辞が付く。\n+10で「名匠」になる。';

  @override
  String get forgeBalance => '残高：';

  @override
  String get forgeNoUpgradeItems => '強化可能なアイテムがありません。\n全アイテムが+10か、バッグが空です。';

  @override
  String get forgeSelectItem => 'アイテムを選択';

  @override
  String get forgeAllStats => '全ステータス +8%';

  @override
  String get forgeWeaponDmgSuffix => '  •  武器ダメージ +8%';

  @override
  String get forgeRefinedPrefix => '🏷 +5で「精製」の接頭辞を獲得！';

  @override
  String get forgeMasterworkPrefix => '🏷 +10で「名匠」の接頭辞を獲得！';

  @override
  String forgeUpgradeTo(int tier) {
    return '+$tierへ強化';
  }

  @override
  String get dngTitle => 'ダンジョン';

  @override
  String dngTitleRun(int tier, int floor) {
    return 'T$tier  FL.$floor  —  ダンジョン';
  }

  @override
  String get dngFlee => 'ダンジョンから逃走';

  @override
  String get dngAutoOn => 'オートラン：ON — タップで手動操作に';

  @override
  String get dngAutoOff => 'オートラン：OFF — タップで自動踏破';

  @override
  String get dngAutoPremium => 'オートラン（ステージ5で解放）';

  @override
  String get dngPushOnTip => '深淵への挑戦：ON — ダンジョンロードを倒してさらに深く降りる';

  @override
  String get dngPushOffTip => '深淵への挑戦：OFF — 踏破階層で走破終了';

  @override
  String get dngPushOnMsg =>
      '深淵への挑戦ON——ダンジョンロードを倒して、ますます過酷になる深淵階層へ降りよう（より豊富なミスリル＋ユニークの確率）。いつでも逃走して踏破分を確保できる。';

  @override
  String get dngPushOffMsg => '深淵への挑戦OFF——ダンジョンロードを倒すと走破が終了する。';

  @override
  String get dngLeaderboard => 'ダンジョンのリーダーボード';

  @override
  String get dngAutoPremiumMsg => 'オートランはキャンペーンのステージ5で解放される。';

  @override
  String get dngTutorial =>
      '各階層で二つの扉から一つを選ぶ。倒した敵はボーンを落とす——旅の商人で使って走破中ずっと続くバフを得よう。戦利品はヒーローが斃れても即座に君のものだ。';

  @override
  String get dngWhatToExpect => '予想される内容';

  @override
  String get dngExpCombat => '戦闘 — ゴールドのために戦う';

  @override
  String get dngExpElite => 'エリート — 手強い敵、アイテムドロップ確定';

  @override
  String get dngExpAmbush => '奇襲 — 敵が先手、高ゴールド';

  @override
  String get dngExpRest => '休息地 — HPを20%回復';

  @override
  String get dngExpTreasure => '宝物 — ゴールドとかけらを得る';

  @override
  String get dngExpShrine => '祭壇 — 走破中ずっと続く祝福を選ぶ';

  @override
  String get dngExpChest => '施錠された宝箱 — かけらを使ってレアアイテムを得る';

  @override
  String get dngExpTrap => '罠 — 回避不能のダメージ';

  @override
  String get dngExpBoss => 'ボス（5階層ごと）— ハイリスク・ハイリターン';

  @override
  String get dngBonesHint => '倒した敵はボーンを落とす——旅の商人で使おう。';

  @override
  String get dngExpectedLoot => '予想される戦利品';

  @override
  String get dngLootGold => 'ゴールド';

  @override
  String get dngLootGoldDetail => '戦闘、宝物部屋、休息の補給から';

  @override
  String get dngLootShards => 'かけら';

  @override
  String get dngLootShardsDetail => '走破中の宝物部屋と宝箱から';

  @override
  String get dngLootItems => 'アイテム';

  @override
  String dngLootItemsDetail(String tier) {
    return '君の深度でのアイテムティア：$tier  （エリートとボスはより良いものを落とす）';
  }

  @override
  String get dngLootMythril => 'ミスリル';

  @override
  String dngLootMythrilDetail(int a, int b) {
    return '5階で約$a  •  10階で約$b';
  }

  @override
  String dngYourBest(int f, int m) {
    return '自己ベスト：$f階  •  約$mミスリル';
  }

  @override
  String get dngNoRecord => '記録なし';

  @override
  String dngDeepestFloor(int f) {
    return '最深階層：$f';
  }

  @override
  String dngDailyAttempts(int r, int max) {
    return 'デイリー挑戦回数：$r / $max';
  }

  @override
  String dngEnterTier(int tier) {
    return '入場  ティア$tier';
  }

  @override
  String get dngNoAttempts => '挑戦回数なし';

  @override
  String dngBuyExtra(int cost) {
    return '$cost Zコイン — 追加挑戦1回を購入';
  }

  @override
  String get dngBossFloor => '☠ ボス階層';

  @override
  String dngBossIn(int n) {
    return '☠ あと$n階でボス';
  }

  @override
  String get dngChoosePath => '進む道を選べ';

  @override
  String get dngNextBoss => '☠ 次の階層：ボス';

  @override
  String get dngMystery => 'ミステリー';

  @override
  String get dngGoblin => '💰 宝物ゴブリン';

  @override
  String get dngEnter => '入る';

  @override
  String get dngMystery1 => '印のない扉。';

  @override
  String get dngMystery2 => '幸運か、危険か？';

  @override
  String dngGoblinHp(Object hp) {
    return '$hp HP  •  5ラウンド後に逃走';
  }

  @override
  String get dngGoblinReward => '時間内に倒せばゴールド6倍！';

  @override
  String get dngGuaranteedDrop => 'アイテムドロップ確定';

  @override
  String get dngStrikesFirst => '先手を打つ — 高ゴールド';

  @override
  String get dngDoorBlessing => '祝福……';

  @override
  String get dngDoorCurse => 'それとも呪い？';

  @override
  String get dngMakeCamp => '野営する';

  @override
  String get dngRecoverHp => 'HPを回復';

  @override
  String get dngRareInside => '中にレアアイテム';

  @override
  String dngShardsToOpen(Object n) {
    return '開けるにかけら$n個';
  }

  @override
  String dngPlusGold(Object g) {
    return '+$gゴールド';
  }

  @override
  String dngPlusShards(Object s) {
    return '+$sかけら';
  }

  @override
  String dngMinusHp(Object d) {
    return '-$d HP';
  }

  @override
  String dngEnemyStats(Object hp, Object atk) {
    return '$hp HP  •  $atk ATK';
  }

  @override
  String get dngEnemy => '敵';

  @override
  String get dngSpeedNeeds => 'より高い速度にはスピードブースト／プレミアムパスが必要です。';

  @override
  String get dngTreasureFound => '宝物発見！';

  @override
  String get dngCursed => '✸ 呪われた！';

  @override
  String get dngBlessed => '✧ 祝福された！';

  @override
  String get dngDarkToll => '闇が代償を奪う……';

  @override
  String get dngAncientPower => '古の力が君を流れる。';

  @override
  String get dngLightShadow => '光と影が君の運命に結びつく。';

  @override
  String get dngShrineCorrupted => '汚染された祭壇';

  @override
  String get dngShrineBlessed => '祝福された祭壇';

  @override
  String get dngShrineAncient => '古の祭壇';

  @override
  String get dngShrineCorruptedFlavor => '暗い力が脈動し、うごめく。呪いは確実——だが力が待つ。';

  @override
  String get dngShrineBlessedFlavor => 'この場所から温かな神聖な光が放たれる。祝福は確定だ。';

  @override
  String get dngShrineTwinFlavor => '内に二つの力が蠢く——君は祝福と呪いの両方を受ける。';

  @override
  String get dngShrineNormalFlavor =>
      '神秘的な祭壇が未知の力で脈動する。\n入って祝福を……あるいは呪いを受けよう。\nどちらかは手遅れになるまで分からない。';

  @override
  String get dngAcceptCurse => '呪いを受ける';

  @override
  String get dngReceiveBlessing => '祝福を受ける';

  @override
  String get dngEnterTwin => '入る  （2つの効果）';

  @override
  String get dngEnterShrine => '祭壇に入る';

  @override
  String dngActiveEffects(int n) {
    return '有効な効果：$n';
  }

  @override
  String get dngSkip => 'スキップ';

  @override
  String dngGuaranteeBless(int c) {
    return '✧  祝福を確定  （$c ◆）';
  }

  @override
  String dngTrapDamage(int dmg, int pct) {
    return '$dmgダメージを受けます（最大HPの$pct%）。';
  }

  @override
  String get dngLockedChest => '施錠された宝箱';

  @override
  String get dngChestContains => 'レアまたはエピックのアイテムが入っている。';

  @override
  String dngCostShards(Object cost) {
    return '$costかけら';
  }

  @override
  String dngHave(int n) {
    return '（所持$n）';
  }

  @override
  String dngCostZcoins(int cost) {
    return '$cost Zコイン';
  }

  @override
  String get dngMerchantQuote => '「ボーンと引き換えに小物を、旅人よ。ボーンが多いほど上等な品を」';

  @override
  String dngBones(int n) {
    return '🦴  $nボーン';
  }

  @override
  String dngBoneCost(int c) {
    return '$c 🦴';
  }

  @override
  String get dngClaimRelic => '☠ ボス撃破 — 聖遺物を受け取る';

  @override
  String get dngSkipDescend => 'スキップ — 降りる';

  @override
  String get dngReturn => '戻る';

  @override
  String dngDescendTo(int n) {
    return '$n階へ降りる';
  }

  @override
  String get dngFallen => '☠ 敗北';

  @override
  String get dngGotAway => '💰 逃げられた！';

  @override
  String get dngVictory => '✓ 勝利';

  @override
  String dngAmbushHit(int n) {
    return '奇襲が戦闘前に$nダメージを与えた。';
  }

  @override
  String dngItemToBag(String name, String label) {
    return '✦ $name（$label）→ バッグ';
  }

  @override
  String get dngRested => '⊕ 休息した';

  @override
  String get dngTreasureCollected => '✦ 宝物を回収';

  @override
  String get dngBlessingReceived => '✧ 祝福を受けた';

  @override
  String get dngSlainTrap => '☠ 罠に倒された';

  @override
  String get dngTrapSurvived => '✸ 罠を切り抜けた';

  @override
  String get dngChestOpened => '◆ 宝箱を開けた';

  @override
  String get dngLootAdded => '戦利品はすでに君のアカウントに追加された。';

  @override
  String dngLordFallen(int z, int g) {
    return 'ダンジョンロードが斃れた！\n+5ミスリル  •  +$z Zコイン  •  +$gゴールド  •  ボーナスアイテム';
  }

  @override
  String dngTierN(int t) {
    return 'ティア$t';
  }

  @override
  String get dngFloor => '階層';

  @override
  String get dngRooms => '部屋';

  @override
  String get dngBosses => 'ボス';

  @override
  String get dngGold => 'ゴールド';

  @override
  String get dngShards => 'かけら';

  @override
  String dngTierCleared(int t) {
    return '✓ ティア$t制覇 — オート解放！';
  }

  @override
  String get dngNewRecord => '★ 新記録！';

  @override
  String get dngAllLootAdded => '全ての戦利品が君のアカウントに追加された。';

  @override
  String get dngYouFallen => '君は斃れた';

  @override
  String get dngCleared => 'ダンジョン制覇！';

  @override
  String get dngRunEnded => '走破終了';

  @override
  String get dngAutoLocked => '🔒 オート';

  @override
  String get dngStop => '◉ 停止';

  @override
  String get dngAuto => '✦ オート';

  @override
  String get dngRunAgain => 'もう一度走破';

  @override
  String get dngReturnHall => 'ホールへ戻る';

  @override
  String get auraEquipped => '装備中';

  @override
  String get auraOn => 'ON';

  @override
  String auraCost(int n) {
    return '費用：$n Zコイン';
  }

  @override
  String auraUnlockTitle(String name) {
    return '$nameを解放しますか？';
  }

  @override
  String get auraAllAuras => '全オーラ';

  @override
  String get auraAllSkins => '全スキン';

  @override
  String get auraAllPets => '全ペット';

  @override
  String get auraRemoveAura => 'オーラを外す';

  @override
  String get auraRemoveSkin => 'スキンを外す';

  @override
  String get auraDismissPet => 'ペットを下げる';

  @override
  String get auraBattleCompanion => '戦闘の相棒';

  @override
  String get auraWaystones => 'ウェイストーン';

  @override
  String get auraAttackEffects => '攻撃エフェクト';

  @override
  String get auraCharSlots => 'キャラクタースロット';

  @override
  String get auraCompanionNote => '相棒は一度に1体だけ有効にできる。それぞれが小さなパッシブボーナスを与える。';

  @override
  String get auraBeforeAfter => 'ビフォー／アフター';

  @override
  String get auraAllSlots => '全12スロット解放済み。';

  @override
  String auraAdoptTitle(String name) {
    return '$nameを迎えますか？';
  }

  @override
  String auraPetBonus(String label) {
    return '✦ $label';
  }

  @override
  String get auraMaxEvolution => '★★ 最大進化';

  @override
  String auraOwned(Object count) {
    return '所持：$count';
  }

  @override
  String auraWaystoneDesc(Object h, String m) {
    return '$h時間  ·  放置収入$m×';
  }

  @override
  String auraHitEvery(String text) {
    return '一撃ごとに「$text」';
  }

  @override
  String auraSlotN(Object n) {
    return 'スロット$n';
  }

  @override
  String get auraAddSlot => 'キャラクターセーブスロットをもう1つ追加する。';

  @override
  String get auraUnlock => '解放';

  @override
  String get auraAdopt => '迎える';

  @override
  String get auraBuy => '購入';

  @override
  String get auraEvolve => '進化';

  @override
  String get auraEquip => '装備';

  @override
  String get auraActive => '有効';

  @override
  String get auraSendOut => '送り出す';

  @override
  String get auraStackAuras =>
      '所持している全オーラのボーナスは自動で累積する——全て保持される。装備はどの輝きを見せるか選ぶだけだ。';

  @override
  String get auraStackSkins =>
      '所持している全スキンのボーナスは自動で累積する——全て保持される。装備はどの見た目をまとうか選ぶだけだ。';

  @override
  String get armTabUniques => 'ユニーク';

  @override
  String get armTabMythic => 'ミシック';

  @override
  String get armTabSets => 'セットアイテム';

  @override
  String get armTabArtifacts => 'アーティファクト';

  @override
  String get armNoLegendaries => 'このクラスのレジェンダリーはありません。';

  @override
  String armClassUniques(int count) {
    return 'クラスユニーク $count個';
  }

  @override
  String get armOwned => '所持';

  @override
  String armSlotReqLevel(String slot, int lvl) {
    return '$slot  •  必要レベル $lvl';
  }

  @override
  String get armStats => 'ステータス';

  @override
  String get armAbilityEnh => 'アビリティ強化';

  @override
  String armAbilityDamage(String x) {
    return '• アビリティダメージ ×$x';
  }

  @override
  String armAbilityDuration(Object n) {
    return '• 持続時間 +$nラウンド';
  }

  @override
  String armAbilityCooldown(String v) {
    return '• クールダウン $vラウンド';
  }

  @override
  String armOnCast(String desc) {
    return '• 発動時：$desc';
  }

  @override
  String get armHowToFind => '入手方法';

  @override
  String get armDropCampaign => 'キャンペーンのボス';

  @override
  String get armDropTower => 'タワーアセンションのボス';

  @override
  String get armDropBossRush => 'ボスラッシュの走破';

  @override
  String get armDropGauntlet => 'ガントレット踏破';

  @override
  String get armRate2 => 'ボスキルごとに2%';

  @override
  String get armRate03 => 'ボスキルごとに0.3%';

  @override
  String get armRateRare => 'レアなボーナスドロップ';

  @override
  String get armDropsClassSpecific => 'ドロップはクラス固有——君のクラス用のアイテムしか落ちない。';

  @override
  String get armNoMythic => 'ミシックアイテムはまだありません';

  @override
  String get armMythicHint => 'キャンペーンのボスを倒すとキルごとに0.5%の確率。';

  @override
  String get armMythicItems => 'ミシックアイテム';

  @override
  String armSlotLv(String slot, int lvl) {
    return '$slot  •  Lv$lvl';
  }

  @override
  String armKeyword(String name) {
    return '$nameキーワード';
  }

  @override
  String get armSetItemsTitle => 'セットアイテム';

  @override
  String armFraction(int a, int b) {
    return '$a / $b';
  }

  @override
  String get armEquippedLower => '装備中';

  @override
  String get armSetBonuses => 'セットボーナス';

  @override
  String armPc(Object n) {
    return '$n個';
  }

  @override
  String get armUniqueBlurb =>
      'ユニークアイテムはクラス専用で、アビリティを劇的に強化する。それぞれが特定のクラスアビリティを増幅する。ドロップ率：ボスキルごとに2%。';

  @override
  String get armMythicBlurb =>
      '最も希少な手続き生成ティア。ミシックアイテムは最高値の3ステータスと強力なキーワード効果を持つ。ドロップ率：ボスキルごとに0.5%。';

  @override
  String get armSetBlurb =>
      '同じセットの複数ピースを集めて強力なボーナスを解放しよう。セットは完全ボーナスに6ピースが必要になった。ドロップ率：ボスキルごとに0.3%。';

  @override
  String armArtifactBlurb(int count) {
    return '$count個の3ピースアーティファクトセット。アーティファクトグリッドに2つの緑のピースを合わせて装備で部分ボーナス、3つ全てで完全ボーナス。セットピースはダンジョン、ボスラッシュ、キャンペーンのボスから落ちる。';
  }

  @override
  String get armSetPieces => 'セットピース';

  @override
  String get armArtifactSets => 'アーティファクトセット';

  @override
  String armCollected(int a, int b) {
    return '収集  $a / $b種を所持';
  }

  @override
  String endlessStage(int n) {
    return 'ステージ$n';
  }

  @override
  String endlessNextReward(int n) {
    return '次の報酬：$n階';
  }

  @override
  String get endlessChallengeBoss => 'ボスに挑戦';

  @override
  String get endlessPremiumAutoClear => '🔒  キャンペーンのステージ5に到達してボスを自動踏破';

  @override
  String get endlessRewards => '報酬：';

  @override
  String get endlessDrop => 'ドロップ：';

  @override
  String get endlessGold => 'ゴールド';

  @override
  String get endlessXp => '経験値';

  @override
  String get endlessRespawns => 'リスポーン';

  @override
  String endlessTowerShards(String n) {
    return '+$n タワーかけら';
  }

  @override
  String endlessMilestone(Object n) {
    return '★ マイルストーン：$nキル ★';
  }

  @override
  String endlessMilestoneReward(String gold, Object s) {
    return '+$goldゴールド  +$s ◆';
  }

  @override
  String get endlessEnemyStirs => '敵が再び蠢く……';

  @override
  String get endlessDefeatBody => 'ヒーローが圧倒された。\nステータスを強化して再挑戦しよう。';

  @override
  String get pvpNoStamina => 'スタミナなし！45分ごとに1回復する。';

  @override
  String get pvpTitle => 'PVPアリーナ';

  @override
  String get pvpSimLab => 'シミュラボ';

  @override
  String get pvpRefresh => 'リーダーボードを更新';

  @override
  String get pvpLeaderboard => 'リーダーボード';

  @override
  String pvpToday(String label) {
    return '本日：$label';
  }

  @override
  String pvpWinsToday(Object wins, Object dmg) {
    return '本日$wins勝  •  総ダメージ$dmg';
  }

  @override
  String get pvpClaimed => '✓ 受取済み';

  @override
  String get pvpNoChallengers => 'まだ挑戦者がいません';

  @override
  String get pvpNoChallengersSub => 'マッチを戦ってリーダーボードに参加し、\n自分の実力を確かめよう。';

  @override
  String pvpHpAc(Object hp, Object ac) {
    return 'HP:$hp  AC:$ac';
  }

  @override
  String get pvpStamina => 'スタミナ  ';

  @override
  String get pvpStaminaTip => 'スタミナは45分ごとにハート1つ回復する。';

  @override
  String get pvpRating => 'レーティング';

  @override
  String get pvpWins => '勝利';

  @override
  String get pvpLosses => '敗北';

  @override
  String get pvpWL => '勝/敗';

  @override
  String pvpLeague(String name) {
    return '$nameリーグ';
  }

  @override
  String get pvpNearRank => '君のランク付近';

  @override
  String get pvpPlayersAbove => '— 君のすぐ上のプレイヤー';

  @override
  String pvpClassLv(String cls, Object lvl) {
    return '$cls  Lv$lvl';
  }

  @override
  String get pvpChallenge => '挑戦';

  @override
  String get pvpBattleLog => 'バトルログ';

  @override
  String get pvpBattleLogTip => 'バトルログ';

  @override
  String get pvpNoCombat => 'まだ戦闘なし。';

  @override
  String get pvpClose => '閉じる';

  @override
  String pvpVs(String hero, String opp) {
    return 'PVP  —  $hero 対 $opp';
  }

  @override
  String get pvpReturnArena => 'アリーナへ戻る';

  @override
  String get pvpFighting => '戦闘中……';

  @override
  String invBagCount(Object n, Object cap) {
    return '（$n/$cap）';
  }

  @override
  String invBuyTab(Object cost) {
    return '+ タブ  $cost';
  }

  @override
  String get invAutoEquip => 'オート装備';

  @override
  String invTabN(Object n, Object count) {
    return 'タブ$n  （$count）';
  }

  @override
  String get invEquipment => '装備';

  @override
  String invBag(Object n, Object cap) {
    return 'バッグ  （$n/$cap）';
  }

  @override
  String get invUnequip => '外す';

  @override
  String get invNoItems => 'このタブにアイテムがありません。';

  @override
  String invReqClass(String cls) {
    return '$clsが必要';
  }

  @override
  String invReqLevel(Object lvl) {
    return 'レベル$lvlが必要';
  }

  @override
  String invReqTier(Object t) {
    return 'ティア$tが必要';
  }

  @override
  String get invCannotEquip => '装備不可';

  @override
  String get invEquip => '装備';

  @override
  String get invUnlock => 'ロック解除 🔓';

  @override
  String get invLock => 'ロック 🔒';

  @override
  String get invDiscard => '破棄';

  @override
  String get invAny => '全て';

  @override
  String invUniqueOnly(String cls) {
    return '★ ユニーク — $cls専用';
  }

  @override
  String get invWrongClass => '（クラス違い）';

  @override
  String get invColStat => 'ステータス';

  @override
  String get invColThis => 'これ';

  @override
  String get invColEqpd => '装備中';

  @override
  String get invColDiff => '差分';

  @override
  String get invEmptySocket => '空のソケット';

  @override
  String get invCraftGems => '宝石はフォージ → 宝石タブで作成';

  @override
  String get invRemove => '取り外す';

  @override
  String get invSocket => 'はめ込む';

  @override
  String invChooseGem(String name) {
    return '$nameにはめ込む宝石を選択';
  }

  @override
  String invOnThis(String slot, String bonus) {
    return 'この$slotに：$bonus';
  }

  @override
  String get invRemoveGem => '宝石を取り外しますか？';

  @override
  String get invDestroy => '破壊';

  @override
  String get invSort => '並び替え：';

  @override
  String get invFilter => 'フィルター：';

  @override
  String invGemsAvailable(Object count) {
    return 'はめ込める宝石が$count個あります';
  }

  @override
  String invRemoveBody(String name) {
    return '$nameは破壊されます。取り外した宝石は復元できません。';
  }

  @override
  String invReplaceBody(String old, String gnew) {
    return '$oldは破壊され、$gnewに置き換わります。';
  }

  @override
  String get npcRoster => '名簿';

  @override
  String get npcSynergies => 'シナジー';

  @override
  String get npcTitle => '傭兵';

  @override
  String get npcTotalBonuses => '有効な総ボーナス';

  @override
  String get npcBattleParty => '戦闘パーティ';

  @override
  String npcFielded(Object count, Object max) {
    return '$count / $max出撃中';
  }

  @override
  String get npcUnknown => '未知の傭兵';

  @override
  String npcBattleAbility(String name) {
    return '戦闘アビリティ：$name';
  }

  @override
  String npcUnlock(String label) {
    return '解放条件：$label';
  }

  @override
  String npcProgress(Object a, Object b) {
    return '$a / $b';
  }

  @override
  String npcLvTalent(Object n) {
    return 'Lv $n タレント';
  }

  @override
  String npcChosen(String name) {
    return '選択中：$name';
  }

  @override
  String get npcMilestoneComplete => 'マイルストーン達成 — 勧誘中……';

  @override
  String get npcMax => '★ 最大';

  @override
  String get npcStarRank => 'スターランク';

  @override
  String npcStars(Object a, Object b) {
    return '$a / $b';
  }

  @override
  String get npcFullyAscended => '★ 完全アセンド — 各スターが有効レベルを+1する。';

  @override
  String npcAscendStar(Object n) {
    return 'アセンド ★$n';
  }

  @override
  String npcYouHave(Object n) {
    return '所持：$nミスリル';
  }

  @override
  String get npcStarInfo => '各スター = この傭兵のボーナスの有効レベル+1。';

  @override
  String get npcPassiveOnly => 'パッシブボーナスのみ——常時有効。';

  @override
  String npcCostShards(Object n) {
    return '費用：◆ $nかけら';
  }

  @override
  String get npcTutorial =>
      '傭兵は特定のマイルストーンを達成すると永続的に加わる仲間だ。🤝 それぞれが毎回の戦闘でパッシブ戦闘ボーナスを与え、他の傭兵とシナジーしてさらなる力を発揮できる。';

  @override
  String npcRecruited(Object a, Object b) {
    return '$a / $b 勧誘済み';
  }

  @override
  String get npcNoMercs => 'まだ傭兵を勧誘していません。マイルストーンを達成して解放しよう。';

  @override
  String npcChipDamage(Object n) {
    return '+$n% ダメージ';
  }

  @override
  String npcChipAc(Object n) {
    return '+$n% AC';
  }

  @override
  String npcChipShards(Object n) {
    return '+$n% かけら';
  }

  @override
  String npcChipHp(Object n) {
    return '+$n% HP';
  }

  @override
  String get shopTabBundles => 'バンドル';

  @override
  String get shopTabVip => 'VIP';

  @override
  String get shopTabStarter => 'スターター';

  @override
  String get shopTabResources => 'リソース';

  @override
  String get shopTabCosmetics => '装飾';

  @override
  String get shopSecBundles => 'Zコインバンドル';

  @override
  String get shopSecBundlesSub => 'ショップ用のプレミアム通貨';

  @override
  String get shopSecVip => 'VIP購読';

  @override
  String get shopSecVipSub => '継続的な特典と恩恵';

  @override
  String get shopSecStarter => 'スターターパック';

  @override
  String get shopSecStarterSub => '買い切りのバンドル';

  @override
  String get shopSecResources => 'リソース';

  @override
  String get shopSecResourcesSub => 'Zコインをゴールドと素材に使う';

  @override
  String get shopSecAuras => 'オーラ';

  @override
  String get shopSecAurasSub => '輝きを装備——所持オーラのボーナスは常に累積';

  @override
  String get shopSecBoosts => 'ブースト';

  @override
  String get shopSecBoostsSub => '永続的なステータスブースト';

  @override
  String get shopSecTitles => '称号';

  @override
  String get shopSecTitlesSub => '名前の下に表示される位階';

  @override
  String get shopSecColours => '名前の色';

  @override
  String get shopSecColoursSub => 'ヒーロー名の色＋輝き';

  @override
  String get shopSecFrames => 'フレーム';

  @override
  String get shopSecFramesSub => 'ヒーロー肖像の周りのフレーム';

  @override
  String get shopSecSlots => 'キャラクタースロット';

  @override
  String get shopSecSlotsSub => '追加のキャラクターセーブスロット';

  @override
  String get shopPremiumArmor => 'プレミアムクラス防具';

  @override
  String shopEndgameSkin(String cls) {
    return '$cls · エンドゲームスキン';
  }

  @override
  String get shopIncludedBonuses => '含まれるボーナス';

  @override
  String get shopEverySkin => '全てのショップスキンボーナスを統合';

  @override
  String get shopEquippedCheck => '✓ 装備中';

  @override
  String get shopUnequip => '外す';

  @override
  String shopUnlockPrice(String price) {
    return '解放  ·  $price';
  }

  @override
  String get shopStoreUnavailable => 'ストアが利用できません——後ほどお試しください。';

  @override
  String get shopVipSub => 'VIP購読';

  @override
  String get shopSubscribed => '✓ 購読中';

  @override
  String shopSubscribe(String price) {
    return '購読  $price';
  }

  @override
  String get shopEverythingPlus => 'ヴァンガードの盟約の全内容に加えて：';

  @override
  String get shopIncludedPerks => '含まれる特典';

  @override
  String get shopGlow => '✦ 輝き';

  @override
  String get shopExclusive => '限定';

  @override
  String get shopNoAd => '今は広告がありません——後ほどお試しください。';

  @override
  String get shopWatchAd => '広告を見る';

  @override
  String get shopComeBackTomorrow => '明日また来て、無料のZコインを受け取ろう！';

  @override
  String get shopWait => 'お待ちください……';

  @override
  String get shopWatch => '見る';

  @override
  String get shopRewardEarned => '報酬獲得';

  @override
  String shopPlusZcoins(Object amount) {
    return '+$amount Zコイン';
  }

  @override
  String get shopCollect => '受け取る';

  @override
  String get shopPurchasesRestored => '購入を復元しました。有効な購読やパックは再適用されました。';

  @override
  String get shopRestorePurchases => '購入を復元';

  @override
  String artSalvageTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'アーティファクト$count個を分解しますか？',
      one: 'アーティファクト$count個を分解しますか？',
    );
    return '$_temp0';
  }

  @override
  String get artSalvage => '分解';

  @override
  String artSalvaged(int n, Object gained) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'アーティファクト$n個を分解して◆$gainedミスリルを得た。',
      one: 'アーティファクト$n個を分解して◆$gainedミスリルを得た。',
    );
    return '$_temp0';
  }

  @override
  String get artTable => 'アーティファクトテーブル';

  @override
  String artSlots(Object n, Object max) {
    return '$n/$maxスロット';
  }

  @override
  String artAutoEquipped(Object n) {
    return '最良のアーティファクト$n個を自動装備した。';
  }

  @override
  String get artNoneToEquip => '装備できるアーティファクトがありません。';

  @override
  String get artAutoEquip => '⚡ オート装備';

  @override
  String get artSalvageBtn => '♻ 分解';

  @override
  String get artTitle => 'アーティファクト';

  @override
  String get artPlaceHint => 'アーティファクトをテーブルに置いてボーナスを得よう。';

  @override
  String get artTableBonuses => 'テーブルボーナス';

  @override
  String get artCollection => 'コレクション';

  @override
  String artCount(Object n) {
    return '（$n）';
  }

  @override
  String artTapToPlace(String name) {
    return 'グリッドのマスをタップして「$name」を配置';
  }

  @override
  String get artTapCancel => 'もう一度タップでキャンセル';

  @override
  String get artSet => 'セット';

  @override
  String artUpgradeCost(Object cost) {
    return '$costミスリル';
  }

  @override
  String artNoSets(Object n) {
    return 'まだセットピースを装備していません——発見すべきセットが$n個。';
  }

  @override
  String artCountOf3(Object count) {
    return '$count / 3';
  }

  @override
  String get artHowToGet => 'アーティファクトの入手方法';

  @override
  String get artRowCampaign => 'キャンペーンのボス';

  @override
  String get artRowCampaignDesc => 'ボスステージのキルごとに約25%の確率で落ちる。';

  @override
  String get artRowDungeon => 'ダンジョンの走破';

  @override
  String get artRowDungeonDesc => '倒したボスごとに1つ落ちる——走破あたり最大2個。最も安定した稼ぎ場。';

  @override
  String get artRowBossRush => 'ボスラッシュ';

  @override
  String get artRowBossRushDesc => 'AまたはSランクで走破を踏破するとアーティファクトを獲得。';

  @override
  String artSalvageBody(int count, Object mythril) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '未装備のアーティファクト$count個全てを永久に破壊して◆$mythrilミスリルを得ますか？装備中のアーティファクトは保持されます。',
      one: '未装備のアーティファクト$count個を永久に破壊して◆$mythrilミスリルを得ますか？装備中のアーティファクトは保持されます。',
    );
    return '$_temp0';
  }

  @override
  String get artSetBlurb => '合致する緑のセットピースを集めよう。2つ装備で部分ボーナス、3つ全てで完全ボーナス。';

  @override
  String get art2Set => '2セット';

  @override
  String get art3Set => '3セット';

  @override
  String get ptEssence => 'エッセンス';

  @override
  String ptTheClass(String cls) {
    return '$cls';
  }

  @override
  String ptRespecBranch(String branch) {
    return '$branchを振り直しますか？';
  }

  @override
  String ptRefund(Object refund) {
    return 'エッセンス$refundを返還（75%）';
  }

  @override
  String get ptRespec => '振り直し';

  @override
  String get ptCrossBranch => 'クロスブランチ';

  @override
  String get ptFullRespec => '完全振り直し？';

  @override
  String get ptRespec50 => '振り直し（50 ZC）';

  @override
  String get ptFullRespecBtn => '完全振り直し（50 ZC）';

  @override
  String get ptTitle => 'パッシブツリー';

  @override
  String get ptNow => '現在';

  @override
  String ptUpgradeCost(Object cost) {
    return '強化  （$cost ✦）';
  }

  @override
  String get ptLocked => 'ロック中 — 他のブランチに25ランク費やそう';

  @override
  String get ptLockedMax => 'ロック中 — 先に全ブランチノードを最大に';

  @override
  String ptMaxRankTotal(String val) {
    return '最大ランク — 合計$val';
  }

  @override
  String ptFullRespecBody(Object refund) {
    return '全パッシブノードをリセットします。\nエッセンス$refundを返還（60%）。\n費用：50 Zコイン。';
  }

  @override
  String ptNodesUnlocked(Object count) {
    return '$countノード解放済み';
  }

  @override
  String get ptTutorial =>
      'かけら◆を獲得した——ここで使って、決してリセットされない永続的なパッシブノードを得よう。君のクラスブランチは一番上だ。各ノードはランク5まで上げて、より大きなボーナスを得られる。';

  @override
  String ptBranchesAt25(Object count) {
    return '25に達したブランチ $count / 5';
  }

  @override
  String get homeExp => '経験値';

  @override
  String get homeResources => 'リソース';

  @override
  String get homeGold => 'ゴールド';

  @override
  String get homeShards => 'かけら';

  @override
  String get homeZcoins => 'Zコイン';

  @override
  String get homeMythril => 'ミスリル';

  @override
  String get homeIdleMin => '放置/分';

  @override
  String get homeGoldTip => 'ゴールド\n戦闘と放置収入から得る。\nアップグレードとショップで使う。';

  @override
  String get homeShardsTip =>
      'かけら\n敵のキル、ダンジョン、遠征、ガントレットから得る。\nアビリティ強化、アイテム強化、パッシブツリーのノードに使う。';

  @override
  String get homeZcoinsTip => 'Zコイン\n実績とデイリー宝箱から得る。\nオーラショップでスキン、ペット、オーラに使う。';

  @override
  String get homeMythrilTip =>
      'ミスリル\nダンジョン、ボスラッシュ、プレステージのマイルストーンから得る。\nアーティファクト強化、ダンジョンの接辞の振り直し、祭壇の祝福に使う。';

  @override
  String get homeIdleTip =>
      '放置ゴールド/分\nオフラインでも毎分自動で得られるゴールド。\nヒーローレベル、パッシブ強化、ペットで増加する。';

  @override
  String get homeCurrentCampaign => '現在のキャンペーン';

  @override
  String homeStage(Object n) {
    return 'ステージ$n';
  }

  @override
  String homeNextGoal(Object reward) {
    return '次：$rewardを解放';
  }

  @override
  String homeNextGoalProgress(Object remaining, Object stage) {
    return 'あと$remainingステージ——ステージ$stageを制覇';
  }

  @override
  String get demoModeLocked =>
      '製品版で解放。デモにはキャンペーン全編が含まれる——ダンジョン、PvP、エンドゲームの難易度ティアは製品版で。';

  @override
  String get demoFullGameCta => '製品版を入手';

  @override
  String get homeSecCombat => '戦闘';

  @override
  String get homeSecSocial => 'ソーシャル';

  @override
  String get homeNavChallengeGauntlet => 'チャレンジガントレット';

  @override
  String get homeNavBountyBoard => '賞金首掲示板';

  @override
  String get homeNavSeasonPass => 'シーズンパス';

  @override
  String get homeNavWorldEvent => 'ワールドイベント';

  @override
  String get homeNavLeaderboard => 'リーダーボード';

  @override
  String get homeNavChallengeModifiers => 'チャレンジ修飾子';

  @override
  String get homeQuickAccess => 'クイックアクセス';

  @override
  String get homeGettingStarted => 'はじめに';

  @override
  String get homeStep1 => '最初のキャンペーン戦闘に勝つ';

  @override
  String get homeStep2 => 'ヒーローをレベルアップ——キャラクターシートを見る';

  @override
  String get homeStep3 => 'ヒーローを開いて最初の能力値アップグレードを買う';

  @override
  String get homeStep4 => 'ステージ5に到達——アビリティとデイリーチャレンジが解放！';

  @override
  String get homeHeroSubtitle => 'アップグレード  •  武具庫  •  仲間  •  コーデックス';

  @override
  String get homeTomorrow => '明日：';

  @override
  String get dailyWeekly => '週間';

  @override
  String get dailyClaimAll => '全て受け取る';

  @override
  String get dailyHowItWorks => '仕組み';

  @override
  String get dailyThisWeek => '今週のチャレンジ';

  @override
  String dailyCompleted(Object claimed, Object total) {
    return '$claimed / $total 達成';
  }

  @override
  String get dailyWeeklyLoading => '週間チャレンジを読込中……';

  @override
  String get dailyAboutWeekly => '週間チャレンジについて';

  @override
  String get dailyReady => '準備完了';

  @override
  String get dailyTodayProgress => '本日の進行';

  @override
  String get dailyChest => 'デイリー宝箱';

  @override
  String get dailyClaimedTomorrow => '受取済み！明日また来よう。';

  @override
  String get dailyHintKill => '敵を倒す';

  @override
  String get dailyHintKillD => 'キャンペーンまたはエンドレスモードで戦う';

  @override
  String get dailyHintWin => '戦いに勝つ';

  @override
  String get dailyHintWinD => '敵を倒すと勝利として数えられる';

  @override
  String get dailyHintBoss => 'ボスを倒す';

  @override
  String get dailyHintBossD => 'ステージ5、10、15、20、25、またはエンドレスの5階層ごと';

  @override
  String get dailyHintAbility => 'アビリティを使う';

  @override
  String get dailyHintAbilityD => 'アクティブアビリティは戦闘で自動発動する';

  @override
  String get dailyHintEquip => 'アイテムを装備';

  @override
  String get dailyHintEquipD => 'バッグのアイテムをタップ → インベントリで装備';

  @override
  String get dailyHintGold => 'ゴールドに到達';

  @override
  String get dailyHintGoldD => '所持しているだけでよい';

  @override
  String get dailyHintDamage => 'ダメージを与える';

  @override
  String get dailyHintDamageD => 'どのモードでも累積したダメージ';

  @override
  String get dailyHintIdle => '放置報酬を回収';

  @override
  String get dailyHintIdleD => 'ホーム画面の放置報酬をタップ';

  @override
  String get dailyHintResets => 'リセット';

  @override
  String get dailyHintResetsD => '毎週月曜——毎週5つの新チャレンジ';

  @override
  String get dailyHintRewards => '報酬';

  @override
  String get dailyHintRewardsD => 'デイリーより大きい：エッセンス、ミスリル、Zコイン';

  @override
  String get dailyHintSeasonXp => 'シーズン経験値';

  @override
  String get dailyHintSeasonXpD => '受け取った週間チャレンジごとにシーズン経験値+50';

  @override
  String get dailyHintProgress => '進行';

  @override
  String get dailyHintProgressD => '受取時ではなく月曜0時から計算';

  @override
  String get dailyTutorial =>
      'デイリーチャレンジを達成してゴールド、かけら、エッセンス、Zコインを稼ごう。7つのチャレンジは毎日リセットされる。全て達成するとボーナス宝箱！';

  @override
  String petOwned(Object a, Object b) {
    return '$a / $b 所持';
  }

  @override
  String get petTitle => '相棒';

  @override
  String get petActiveBonuses => '有効なボーナス（所持する全ペット）';

  @override
  String get petNoCompanion => '相棒を装備していません';

  @override
  String get petEquipHint => 'ペットを装備して戦闘に登場させよう。';

  @override
  String get petPremium => '★ プレミアム';

  @override
  String get petInBattle => '戦闘中';

  @override
  String petRecruitTitle(String name) {
    return '$nameを勧誘しますか？';
  }

  @override
  String get petRecruit => '勧誘';

  @override
  String petEvolveTitle(String name) {
    return '$nameを進化させますか？';
  }

  @override
  String petEvolveN(Object n) {
    return '進化  Evo $n';
  }

  @override
  String get petTutorial =>
      'ペットの相棒は戦闘で君に加わり、装備していないものも含めてボーナスをパッシブに積み重ねる。装備すると戦闘中、君のそばに登場する。所持ペットを2回進化させてボーナス値を2倍にしよう。';

  @override
  String petRecruitBody(String desc, String bonus, Object cost) {
    return '$desc\n\nボーナス：$bonus\n\n費用：$cost Zコイン';
  }

  @override
  String petEvolveBody(Object level, String bonus, Object cost) {
    return '進化$levelへアップグレード。\n\n新ボーナス：+$bonus\n費用：$cost Zコイン';
  }

  @override
  String get questTitle => 'クエストライン';

  @override
  String get questAdventure => '冒険クエストライン';

  @override
  String get questAdventureSub => 'ステージ100への道で全ゲームシステムを学ぼう。';

  @override
  String questUnlocksLv30(Object lvl) {
    return 'レベル30で解放  （現在：$lvl）';
  }

  @override
  String get questUltUnlocked => 'アルティメットアビリティ解放';

  @override
  String questUltAvailable(String cls) {
    return '$clsのアルティメットが戦闘で使えるようになった。';
  }

  @override
  String get questProgressLabel => '進行';

  @override
  String questCompleteFirst(Object n) {
    return '先にクエスト$nを達成して解放。';
  }

  @override
  String get questClaimReward => '報酬を受け取る';

  @override
  String get questRewardLabel => '報酬：';

  @override
  String questClassQuestline(String cls) {
    return '$clsクエストライン';
  }

  @override
  String get questComplete5 => '5つのクエストを達成してアルティメットアビリティを解放。';

  @override
  String get subTitle => '専門化';

  @override
  String get subLevel50 => 'レベル50専門化';

  @override
  String subChooseBody(String cls, Object cost) {
    return '$clsの専門化を選ぼう。強力な極意ボーナスとステータスボーナスを即座に与える。後から$cost Zコインで変更できる。';
  }

  @override
  String subClassSpecs(String cls, Object n) {
    return '$clsの専門化  （$n）';
  }

  @override
  String subUnlocksAt(Object lvl) {
    return '専門化はレベル$lvlで解放される。';
  }

  @override
  String subChooseTitle(String name) {
    return '$nameを選びますか？';
  }

  @override
  String get subStatBonuses => 'ステータスボーナス';

  @override
  String get subCapstone => '極意ボーナス';

  @override
  String get subSpecialEffect => '特殊効果';

  @override
  String subChangeLater(Object cost) {
    return '後から$cost Zコインで変更できる。';
  }

  @override
  String get subCouldNotSet => '専門化を設定できませんでした——もう一度お試しください。';

  @override
  String subChangeSpec(Object cost) {
    return '専門化を変更  —  $cost Zコイン';
  }

  @override
  String get subChangeTitle => '専門化を変更しますか？';

  @override
  String subChangeBody(Object cost, Object zcoins) {
    return '$cost Zコインを使って現在の専門化を解除し、新しいものを選びますか？\n\n所持Zコイン：$zcoins';
  }

  @override
  String get subNotEnough => '振り直すにはZコインが足りません。';

  @override
  String get subActiveSubclass => '有効なサブクラス';

  @override
  String get subChosen => '選択済み';

  @override
  String get subActive => '有効';

  @override
  String get subChoosePath => 'この道を選ぶ';

  @override
  String get expTitle => '遠征';

  @override
  String get expCollectAll => '全て回収';

  @override
  String get expDispatchAll => '全て派遣';

  @override
  String get expNoMercs => '傭兵がまだいません';

  @override
  String get expNoMercsSub => 'ヒーローハブの傭兵タブから傭兵を勧誘して遠征に送ろう。';

  @override
  String get expTodayLocations => '本日の目的地';

  @override
  String expRefreshIn(String time) {
    return '🔄 $time';
  }

  @override
  String get expYourParty => '君のパーティ';

  @override
  String get expDispatch => '派遣';

  @override
  String get expDone => '完了';

  @override
  String get expCollectRewards => '報酬を回収';

  @override
  String get expInProgress => '進行中……';

  @override
  String expReturned(String name) {
    return '$nameが帰還した！';
  }

  @override
  String get expDiscovery => '✦  発見';

  @override
  String get expGreat => '大成功';

  @override
  String expDispatchMerc(String name) {
    return '$nameを派遣';
  }

  @override
  String get expChooseLocation => '目的地を選択';

  @override
  String get expDuration => '所要時間';

  @override
  String get expEstRewards => '推定報酬';

  @override
  String get expSend => '遠征に送る';

  @override
  String get acctSignInFailed => 'サインインがキャンセルまたは失敗しました。';

  @override
  String get acctSignOutTitle => 'サインアウトしますか？';

  @override
  String get acctSignOut => 'サインアウト';

  @override
  String get acctSignOutBody => 'ローカルセーブは保持されます。再びサインインするまでクラウド同期は一時停止します。';

  @override
  String get acctDeleteTitle => 'アカウントとデータを削除しますか？';

  @override
  String get acctDeleteAll => '全て削除';

  @override
  String get acctDeleteBody =>
      'これはアカウントと全データ——全キャラクター、クラウドセーブ、PvPの順位、リーダーボードのエントリ——を永久に削除します。この操作は取り消せません。';

  @override
  String get acctDeleted => 'アカウントを削除しました';

  @override
  String get acctDeletedBody => 'アカウントと全データが削除されました。アプリは終了します。';

  @override
  String get acctClose => '閉じる';

  @override
  String get acctPlayer => 'プレイヤー';

  @override
  String get acctSyncNow => '今すぐ同期';

  @override
  String get acctSignOutBtn => 'サインアウト';

  @override
  String get acctSignInGoogle => 'Googleでサインイン';

  @override
  String get acctDeleteAccount => 'アカウントを削除';

  @override
  String get acctDangerSub => 'アカウントと関連する全データを永久に削除します。';

  @override
  String get acctLinked => 'Googleアカウント連携済み';

  @override
  String get acctNotSynced => 'このセッションではまだ同期していません';

  @override
  String get acctNoAccount => '連携アカウントなし';

  @override
  String get acctAboutCloud => 'クラウドセーブについて';

  @override
  String get acctCloud1 => 'サインインしていると進行度は5分ごとに自動同期される。';

  @override
  String get acctCloud2 => '同じGoogleアカウントでどのWindows端末でもプレイできる。';

  @override
  String get acctCloud3 => 'クラウドセーブはGoogleアカウントで安全に保管される。';

  @override
  String get invhTabGear => '装備';

  @override
  String get invhTabGems => '宝石';

  @override
  String get invhTabRunes => 'ルーン';

  @override
  String get invhArcaneDust => '秘術の塵';

  @override
  String invhBag(Object n, Object max) {
    return 'バッグ：$n/$max';
  }

  @override
  String get invhCraftGem => '宝石を作成';

  @override
  String invhCraftTypeGem(String type, Object cost) {
    return '$type宝石を作成  （$cost秘術の塵）';
  }

  @override
  String get invhOwnedGems => '所持する宝石';

  @override
  String invhDismantleBody(String bonus, Object dust) {
    return '$bonus\n\n武器にはめ込むと+ダメージ%、防具にはめ込むとこの宝石の属性の+耐性%。\n\n分解すると秘術の塵$dustを返す。';
  }

  @override
  String invhDismantle(Object dust) {
    return '分解（+$dust秘術の塵）';
  }

  @override
  String invhGemTooltip(String name, String bonus) {
    return '$name\n$bonus\nタップで分解';
  }

  @override
  String get invhTutGear => '最初の装備がドロップした！ここで装備してステータスを強化しよう。';

  @override
  String get invhTutForge => '同じスロットのアイテム2つを合わせて高レアリティの品を作るか、ステータスを打ち直そう。';

  @override
  String get invhTutRunes => 'ルーンを作成して一時的な戦闘バフを得よう。装備を分解して塵を集めよう。';

  @override
  String get invhTutArtifacts => 'アーティファクトをグリッドに置いて永続的なパッシブボーナスを得よう。';

  @override
  String get invhNoGear => 'まだ装備がありません。\n敵を倒して最初のアイテムを見つけよう！';

  @override
  String get ascTitle => 'アセンション';

  @override
  String get ascMetaBoard => 'メタボード';

  @override
  String ascApPoints(Object points) {
    return '$points AP';
  }

  @override
  String get ascLevelLabel => 'アセンションレベル：';

  @override
  String get ascPrestigeLabel => 'プレステージレベル：';

  @override
  String get ascBody =>
      'アセンションは最も深いリセット——転生をアセンションポイント（AP）に変換する。犠牲にした転生1つにつき1 APを得るので、アセンド前に多く貯めるほど見返りが大きい。\n\nAPは2通りに使える——どちらも永続で、今後の全リセットを生き延びる：\n• 下のメタボード（経験値、ゴールド、ダメージ、放置、プレステージボーナス）\n• アビリティ画面でクラスアビリティをアセンド（ティアごとに+10%威力、キャラクターあたり最大60 AP）\n\n保持：アセンションボーナスと使用済みAP、アーティファクト、ミスリル、タワーかけら、元素マスタリー。\n失う：全転生、ヒーローレベル、ゴールド、装備、サブクラス、アビリティランク、キャンペーン進行度。';

  @override
  String ascRequires(Object prestige) {
    return 'アセンドにはプレステージレベル5が必要  （現在：$prestige/5）';
  }

  @override
  String ascAscendAp(Object ap) {
    return 'アセンド  (+$ap AP)';
  }

  @override
  String get ascConfirmTitle => 'アセンドしますか？';

  @override
  String ascConfirmBody(Object rebirths, Object ap) {
    return '転生$rebirths回を犠牲にしてアセンションポイント$apを得ます。\n\n保持：アセンションボーナス、アーティファクト、ミスリル、タワーかけら、アビリティアセンション。\n失う：全転生、ヒーローレベル、ゴールド、装備、サブクラス、アビリティランク、キャンペーン進行度。\n\nこの操作は取り消せません。';
  }

  @override
  String get weOmegaShop => 'オメガショップ';

  @override
  String get weNowHunting => '現在の狩猟対象';

  @override
  String get weDamageLabel => 'ダメージ：';

  @override
  String weEndsIn(Object d, Object h, Object m) {
    return 'イベント終了まで  $d日 $h時間 $m分';
  }

  @override
  String get weHowToEarn => 'トークンの稼ぎ方';

  @override
  String weHowToEarnDesc(String name) {
    return '$nameはどの戦闘でも15%の確率で現れる。倒すとそれぞれイベントトークンを1〜3個得られる。';
  }

  @override
  String get weEventBoss => '⚔ イベントボス';

  @override
  String get weClaimLegendary => 'レジェンダリー装備を受け取る  （1 🏆 ボストークン）';

  @override
  String weGearForged(String name, Object lv) {
    return '$nameをLv$lvで鍛造した！バッグを確認しよう。';
  }

  @override
  String weRewardClaimed(String name) {
    return '$nameを受け取った！';
  }

  @override
  String get gauLeaderboard => 'ガントレットのリーダーボード';

  @override
  String get gauRewardPreview => '報酬プレビュー（踏破時）';

  @override
  String get gauAutoRestart => 'オート — 君の修飾子で再開中—';

  @override
  String get gauBackToGauntlet => 'ガントレットへ戻る';

  @override
  String gauWave(Object n, Object total) {
    return 'ウェーブ$n / $total';
  }

  @override
  String gauKills(Object kills) {
    return '$killsキル';
  }

  @override
  String gauEssenceBonus(Object pct) {
    return '+$pct% エッセンス';
  }

  @override
  String get brLeaderboard => 'ボスラッシュのリーダーボード';

  @override
  String get brBestScore => 'ベストスコア：';

  @override
  String brBossProgress(Object n, Object total) {
    return 'ボス$n / $total';
  }

  @override
  String get brPlayAgain => 'もう一度プレイ';

  @override
  String get brPossibleRewards => '得られる報酬';

  @override
  String get brRewShards => 'かけら';

  @override
  String get brRewShardsD => 'ボスごとに10  ·  完全踏破で+30';

  @override
  String get brRewEchoes => 'エコー';

  @override
  String get brRewEchoesD => 'ボスごとに6  ·  完全踏破で+25';

  @override
  String get brRewZcoins => 'Zコイン';

  @override
  String get brRewZcoinsD => '完全踏破で15';

  @override
  String get brRewMythril => 'ミスリル';

  @override
  String get brRewMythrilD => '最終ランクに応じて増減';

  @override
  String get brRewArtifact => 'アーティファクト';

  @override
  String get brRewArtifactD => 'A／Sランク踏破で確率ドロップ';

  @override
  String get prgShop => 'パラゴンショップ';

  @override
  String get prgActiveBonuses => '有効なボーナス';

  @override
  String get prgBoard => '✦ パラゴンボード';

  @override
  String get prgBoardHint => '方向にポイントを投資——ランクは永遠にスケールする。';

  @override
  String prgRank(Object rank) {
    return 'ランク$rank';
  }

  @override
  String get prgTutorial =>
      '✦ パラゴンポイントはレベルアップで得られる——レベルごとに1。下のパラゴンボードとショップで使って、決してリセットされない永続的な力を得よう。';

  @override
  String get prgShopSub => 'パラゴンポイントを使って、今後の全走破を通じて持続する永続アップグレードを得よう。';

  @override
  String achClaimedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '🏆  実績$count件を受け取った',
      one: '🏆  実績$count件を受け取った',
    );
    return '$_temp0';
  }

  @override
  String get achYouReceived => '受け取ったもの：';

  @override
  String get achNice => 'いいね！';

  @override
  String achClaimAll(Object n) {
    return '全て受け取る（$n）';
  }

  @override
  String get achEconomy => '経済とシステム';

  @override
  String get achProgress => '進行';

  @override
  String achClaimed(Object claimed, Object total) {
    return '$claimed / $total 受取済み';
  }

  @override
  String achReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '受け取り可能な実績が$count件！',
      one: '受け取り可能な実績が$count件！',
    );
    return '$_temp0';
  }

  @override
  String get runeTitle => 'アビリティルーン';

  @override
  String get runeArcaneDust => '🌀 秘術の塵：';

  @override
  String runeOwned(Object a, Object b) {
    return '📜 所持：$a/$b';
  }

  @override
  String get runeNone => 'このクラスに利用可能なルーンはありません。';

  @override
  String get runeAppBar => 'ルーン';

  @override
  String get runeSocketed => 'はめ込み済み';

  @override
  String get runeNotFound => 'まだ未発見——ボス、ダンジョン、ガントレット、遠征から落ちる。';

  @override
  String get runeEquipFirst => '指輪かアミュレットを装備してこのルーンをはめ込もう。';

  @override
  String runeSocketInto(String name, Object cost) {
    return 'はめ込む → $name  （🌀 $cost）';
  }

  @override
  String get runeBody =>
      'ルーンをはめ込んでアビリティを永続的に強化しよう。\n各ルーンは特定のアビリティを修正する——ダメージ、持続時間、クールダウンを強化。\n装備、宝石、ルーンの分解で得る秘術の塵を消費。';

  @override
  String get achTutorial =>
      '最初のボスを倒した！🏆 実績はマイルストーンを記録し、Zコインとかけらを報酬として与える——ここで受け取り、頻繁に確認しよう。';

  @override
  String get bbLocked => 'ボス賞金首ロック中';

  @override
  String get bbLockedSub => 'キャンペーンのステージ20に到達して、賞金報酬を求めてボス狩りを始めよう。';

  @override
  String bbTitle(Object t) {
    return 'ボス賞金首  •  ティア$t';
  }

  @override
  String get bbDesc => '各キャンペーンボスを倒して賞金を得よう。新ティアに到達すると、より大きな報酬の新セットが現れる。';

  @override
  String get bbNoBounties => '利用可能な賞金首がありません。';

  @override
  String bbStageLv(Object n, Object lv) {
    return 'キャンペーンステージ$n  •  Lv $lv';
  }

  @override
  String bbSlain(String name, String detail) {
    return '$nameを倒した！  $detail';
  }

  @override
  String bbStage(Object n) {
    return 'ステージ$n';
  }

  @override
  String bbGearReward(String rarity) {
    return '🎁 $rarity装備';
  }

  @override
  String bestTotalKills(Object n) {
    return '総キル$n';
  }

  @override
  String get bestTypeMaxed => 'タイプ最大';

  @override
  String bestGoldBonus(Object pct) {
    return '+$pct% ゴールド';
  }

  @override
  String get bestKilled => '撃破';

  @override
  String bestNextDmg(Object n) {
    return '$nキルで次の+1%ダメージ';
  }

  @override
  String get lsTitle => 'デイリーログイン';

  @override
  String get lsComeBack => '明日また来て次の報酬を受け取ろう！';

  @override
  String lsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日',
      one: '$count日',
    );
    return '$_temp0';
  }

  @override
  String lsClaimReward(String label) {
    return '受け取る  $label';
  }

  @override
  String get lsFullCycle => '全30日サイクル';

  @override
  String lsDay(Object d) {
    return '$d日目';
  }

  @override
  String get lsToday => '本日';

  @override
  String get dashTitle => 'キャラクターシート';

  @override
  String get dashDailyReady => 'デイリーチャレンジが受け取り可能！';

  @override
  String get dashAbilityAfford => 'アビリティ強化が可能——アビリティへ';

  @override
  String get dashPassiveAfford => 'パッシブ強化が可能——パッシブへ';

  @override
  String get dashEndlessAfford => 'エンドレス強化が可能——アップグレードへ';

  @override
  String get dashNextAction => '次の行動';

  @override
  String get dashIncomeSummary => '収入の要約';

  @override
  String get dashIdleGold => '放置ゴールド';

  @override
  String get dashBattleKill => '戦闘/キル';

  @override
  String get dashExpeditions => '遠征';

  @override
  String get dashAchievementsNearby => 'もうすぐの実績';

  @override
  String dashDayLoginReward(Object day) {
    return '$day日目ログイン報酬';
  }

  @override
  String dashExpReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '回収可能な遠征が$count件！',
      one: '回収可能な遠征が$count件！',
    );
    return '$_temp0';
  }

  @override
  String dashMercsIdle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '傭兵$count人が待機中——遠征に派遣しよう',
      one: '傭兵$count人が待機中——遠征に派遣しよう',
    );
    return '$_temp0';
  }

  @override
  String get emTitle => '元素マスタリー';

  @override
  String emShards(Object n) {
    return '$nかけら';
  }

  @override
  String get emUp => '上げる';

  @override
  String get spResetsMonthly => '📅 毎月リセット';

  @override
  String get spUnlockPremium => 'プレミアムパスを解放 — 2×経験値＋プレミアムトラック';

  @override
  String get spFree => '無料';

  @override
  String get spPremium => '👑 プレミアム';

  @override
  String get spTier => 'ティア';

  @override
  String spClaimed(Object reward) {
    return '$rewardを受取済み';
  }

  @override
  String get spAllUnlocked => '全ティア解放——お見事！';

  @override
  String spXpToTier(Object xp, Object next, Object tier) {
    return 'ティア$tierまで $xp / $next 経験値';
  }

  @override
  String spClaimedN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '報酬$n件を受け取った',
      one: '報酬1件を受け取った',
    );
    return '$_temp0';
  }

  @override
  String get spNothingToClaim => '受け取るものがありません';

  @override
  String get euEchoes => 'エコー';

  @override
  String get euYourBalance => '君の残高';

  @override
  String get euEchoesCap => 'エコー';

  @override
  String get euTutorial =>
      'ガントレットの走破でエコー🔊を稼ぐ——ここで使って、決してリセットされない永続的な戦闘アップグレードを得よう。これらはゲーム中最も強力なボーナスの一部だ。';

  @override
  String get euPermanent => 'アップグレードはキャラクターごとに永続。ボーナスは全ゲームモードに適用される。';

  @override
  String euForLv(Object n) {
    return 'Lv $n用';
  }

  @override
  String get euActive => '有効';

  @override
  String get lbRefresh => '更新';

  @override
  String get lbNoScores => 'まだスコアがありません——最初の一人になろう！';

  @override
  String get lbPersonalBest => '君の自己ベスト';

  @override
  String get lbRank => 'ランク';

  @override
  String get lbYou => '君';

  @override
  String get lbError => 'リーダーボードを読み込めませんでした。';

  @override
  String get lbNotRanked => 'まだランク外';

  @override
  String get cmTitle => 'チャレンジ修飾子';

  @override
  String get cmOptionalHandicaps => '任意のハンディキャップ';

  @override
  String get cmActive => '有効：';

  @override
  String get cmClear => 'クリア';

  @override
  String get cmDesc =>
      'キャンペーンまたはダンジョンに入る前に修飾子を1つまで有効にできる。修飾子は戦闘を難しくするが、キルごとのかけら報酬を増やす。';

  @override
  String cmEssence(Object pct) {
    return '+$pct% エッセンス';
  }

  @override
  String cmEnemyHp(Object mult) {
    return '敵HP ×$mult';
  }

  @override
  String cmEnemyAtk(Object mult) {
    return '敵ATK ×$mult';
  }

  @override
  String cmHeroHp(Object mult) {
    return 'ヒーローHP ×$mult';
  }

  @override
  String get wClose => '閉じる';

  @override
  String get battleLog => 'バトルログ';

  @override
  String get buffDodge => '回避';

  @override
  String get buffStun => 'スタン';

  @override
  String get dhPowerTip =>
      '中世の力——君の全アップグレード、\n装備、パッシブ、プレステージ、アーティファクト、仲間の総合スコア。';

  @override
  String dhHpTip(Object regen) {
    return 'ヒットポイント——0になると戦いに敗北する。\n再生：$regen HP/ラウンド';
  }

  @override
  String dhXpTip(Object xp, Object lv, Object next) {
    return '経験値——$xpに達するとレベルアップ。\nレベル$lv → $next';
  }

  @override
  String get dhNice => 'いいね';

  @override
  String get bspAbilities => 'アビリティ';

  @override
  String get bspMercs => '傭兵';

  @override
  String get bspEnemyStun => '敵スタン';

  @override
  String get bspPassive => 'パッシブ';

  @override
  String bspDescAtk(Object pct) {
    return 'ヒーローが一撃ごとに+$pct%ダメージを与える。';
  }

  @override
  String bspDescArmor(Object pct) {
    return '+$pct% アーマークラス値——受ける敵ダメージを軽減する。';
  }

  @override
  String get bspDescDodge => 'ヒーローが次の敵の攻撃を完全に回避する。';

  @override
  String bspDescAura(Object hp) {
    return '回復オーラ——各ラウンド開始時に$hp HP回復する。';
  }

  @override
  String bspDescDot(Object dmg) {
    return '継続ダメージ——敵が毎ラウンド$dmgダメージを受ける。';
  }

  @override
  String get bspDescStun => '敵はスタンし、攻撃をスキップする。';

  @override
  String get baMercAbility => '傭兵アビリティ';

  @override
  String get tsCleared => '制覇';

  @override
  String get sgFullyUpgraded => '完全強化済み';

  @override
  String sgNeedGold(Object cost) {
    return '強化に$costゴールド必要';
  }

  @override
  String get fsVictory => '勝利';

  @override
  String get fsDefeat => '敗北';

  @override
  String fsVs(String enemy, Object rounds) {
    return '対 $enemy  ·  $roundsラウンド';
  }

  @override
  String get fsAbilitiesUsed => '使用したアビリティ';

  @override
  String get wnTitle => '新着情報';

  @override
  String get wnLatest => '最新';

  @override
  String get zcShards => 'かけら';

  @override
  String get idbNoItem => '装備なし——直接アップグレード！';

  @override
  String get absTitle => '能力値';

  @override
  String get absBanner =>
      '能力値はゴールドで購入する永続アップグレード。\nどの能力値も自由に強化できる——ゴールドだけが条件だ。';

  @override
  String get absMaxed => '最大';

  @override
  String absNext(Object cost) {
    return '次：$costゴールド';
  }

  @override
  String absRankOf(Object rank, Object max) {
    return 'ランク$rank / $max';
  }

  @override
  String get bestUndiscovered => 'この生物を倒してその秘密を明らかにしよう。';

  @override
  String shopAdOffer(Object n, Object left, Object max) {
    return '広告ごとに$n Zコイン獲得  •  残り$left/$max';
  }

  @override
  String get shopLifetimeTitle => '永遠の盟約';

  @override
  String get shopLifetimeTagline => '一度の購入。全プレミアム特典。永遠に。';

  @override
  String get shopLifetimeBadge => '最高の価値';

  @override
  String get shopLifetimeOwned => '✓ 永久に解放済み';

  @override
  String shopLifetimeBuy(Object price) {
    return '永久解放  ·  $price';
  }

  @override
  String get shopLifetimeIncludes => '全てが含まれる';

  @override
  String get shopLifetimePerk1 => 'アセンダントの王冠の全特典';

  @override
  String get shopLifetimePerk2 => '5×戦闘速度';

  @override
  String get shopLifetimePerk3 => '+100% リソース生成';

  @override
  String get shopLifetimePerk4 => '2×シーズンパス経験値';

  @override
  String get shopLifetimePerk5 => 'プレミアムシーズンパス報酬';

  @override
  String get shopLifetimePerk6 => 'バトルシム利用権';

  @override
  String get shopLifetimePerk7 => '継続課金なし——永遠に';

  @override
  String get shopLifetimePerk8 => 'オートキャンペーン（ステージ5から無料）';

  @override
  String get ratingTitle => 'Zeta Idleを楽しんでいますか？';

  @override
  String get ratingBody => 'しばらく冒険してきましたね！楽しんでいるなら、簡単な評価がゲームの成長に本当に役立ちます。🙏';

  @override
  String get ratingLove => '大好き！';

  @override
  String get ratingMeh => 'あまり';

  @override
  String get saveHeroTitle => 'ヒーローを保存';

  @override
  String get saveHeroBody =>
      'Googleでサインインして進行度をクラウドにバックアップしよう。ヒーローを安全に保ち、端末間で持ち歩ける——無料、一瞬で完了。';

  @override
  String get saveHeroLater => '後で';

  @override
  String get saveHeroConfirm => 'ヒーローを保存';

  @override
  String get saveHeroSynced => '進行度をクラウドに保存しました。';

  @override
  String get saveHeroFailed => 'サインインが完了しませんでした。';

  @override
  String get firstStepsTitle => '最初の一歩';

  @override
  String get firstStepsSubtitle => 'これらを達成して基本を学び、レア宝箱を手に入れよう。';

  @override
  String get firstStepsWinBattle => '最初の戦いに勝つ';

  @override
  String get firstStepsReachStage3 => 'ステージ3に到達';

  @override
  String get firstStepsFirstBoss => '最初のボスを倒す';

  @override
  String get firstStepsReachStage10 => 'ステージ10に到達';

  @override
  String get firstStepsCapstone => 'レア宝箱を受け取る';

  @override
  String get firstStepsClaim => '受け取る';

  @override
  String get firstStepsClaimed => '受取済み';

  @override
  String get firstStepsInProgress => '進行中';

  @override
  String get firstStepsLocked => 'ロック中';
}
