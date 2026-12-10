import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


const Color kAccent = Color(0xFF6FCF4E);
const Color kAccentSoft = Color(0x2E6FCF4E);
const Color kGold = Color(0xFFFFC94A);
const Color kGoldSoft = Color(0x33FFC94A);
const Color kDanger = Color(0xFFE05B5B);
const Color kSurface = Color(0xFF1E262D);
const Color kSurfaceAlt = Color(0xFF151B21);

const LinearGradient kAppGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: <Color>[Color(0xFF1D2830), Color(0xFF0D1114)],
);


const List<String> kBlockAssets = <String>[
  'images/DropperNew.webp',
  'images/AncientDebris.webp',
  'images/1.17DiamondOre.webp',
  'images/AndesiteNew.webp',
  'images/AnvilNew.webp',
  'images/AzaleaLeaves.webp',
  'images/Basalt.webp',
  'images/Bed.webp',
  'images/BedrockNew.webp',
  'images/Bee_nest.webp',
  'images/BeeNestFull.webp',
  'images/BlastFurnace.webp',
  'images/Block_of_Coal.webp',
  'images/BlockOfDiamondNew.webp',
  'images/BlockOfEmeraldNew.webp',
  'images/BlockOfGoldNew.webp',
  'images/BlockOfNetherite.webp',
  'images/BlockOfQuartzNew.webp',
  'images/Blue_IceZ.webp',
  'images/BookshelfNew.webp',
  'images/BrewingStandNew.webp',
  'images/Bricks.webp',
  'images/BrownMushroomBlockNew.webp',
  'images/CauldronNew.webp',
  'images/Chest.webp',
  'images/ChiseledSandstone.webp',
  'images/ClayBlockNew.webp',
  'images/CoalOreNew.webp',
  'images/Coarse_Dirt.webp',
  'images/Copper_Ore_New.webp',
  'images/CopperBlockJE1.webp',
  'images/CrackedStoneBricksNew.webp',
  'images/CraftingTableNew.webp',
  'images/Crying_Obsidian.webp',
  'images/CutRedSandstoneNew.webp',
  'images/CutSandstone.webp',
  'images/DarkPrismarineNew.webp',
  'images/DaylightDetectorInverted.webp',
  'images/DioriteNew.webp',
  'images/Dirt.webp',
  'images/DispenserNew.webp',
  'images/Dragon_Egg.webp',
  'images/DriedKelpBlock.webp',
  'images/EnchantmentTableNew.webp',
  'images/End_Stone_Bricks_new.webp',
  'images/EnderChestNew.webp',
  'images/EndPortalFrame.webp',
  'images/EndStoneNew.webp',
  'images/Fence_Gate.webp',
  'images/FletchingTable.webp',
  'images/FurnaceNew.webp',
  'images/GlassNew.webp',
  'images/GlassPaneNew.webp',
  'images/Glowstone.webp',
  'images/GraniteNew.webp',
  'images/Grimstone_JE1.webp',
  'images/Grindstone.webp',
  'images/HoneyBlockV2.webp',
  'images/HoneycombBlock.webp',
  'images/HopperNew.webp',
  'images/IceNew.webp',
  'images/Iron_Bars_Image.webp',
  'images/IronBlockNew.webp',
  'images/JackOLanternNew.webp',
  'images/JukeBoxNew.webp',
  'images/LapisLazuliBlockNew.webp',
  'images/LavaCurrent.webp',
  'images/Lever.webp',
  'images/LitBlastFurnace.webp',
  'images/LitSmoker.webp',
  'images/Lodestone.webp',
  'images/Loom.webp',
  'images/MelonNew.webp',
  'images/MobSpawnerNew.webp',
  'images/Moss_Block.webp',
  'images/MossyCobblestoneNew.webp',
  'images/mycelium.webp',
  'images/NetherBrickNew.webp',
  'images/NetherGoldOreNew.webp',
  'images/NetherGrassBlueNew.webp',
  'images/NetherQuartzOreNew.webp',
  'images/NetherrackNew.webp',
  'images/New_Cactus.webp',
  'images/Note_Block.webp',
  'images/ObserverNew.webp',
  'images/Obsidian.webp',
  'images/PolishedAndesiteNew (1).webp',
  'images/Polished_Diorite.webp',
  'images/PolishedGraniteNew.webp',
  'images/PowderSnow.webp',
  'images/PrismarineBrickNew.webp',
  'images/PumpkinNew.webp',
  'images/RedChiseledSandstoneNew.webp',
  'images/RedMushroomBlockNew.webp',
  'images/RedNetherGrassNew.webp',
  'images/RedSandNew.webp',
  'images/RedSandstoneNew copy.webp',
  'images/RedSandstoneNew.webp',
  'images/RedstoneBlockNew.webp',
  'images/RedstoneLampNew.webp',
  'images/RedstoneOreNew.webp',
  'images/SandNew.webp',
  'images/SandstoneNew.webp',
  'images/SeaLantern.webp',
  'images/SlimeBlockNew copy.webp',
  'images/SmithingTable.webp',
  'images/SmokerOff.webp',
  'images/SmoothQuartz.webp',
  'images/SnowBlockNew.webp',
  'images/SpongeNew.webp',
  'images/StandingScaffolding.webp',
  'images/StoneBricksNew.webp',
  'images/Stonecutter.webp',
  'images/SugerCaneNew.webp',
  'images/TargetBlock.webp',
  'images/TNTNew.webp',
  'images/UnnamedLightBlock.webp',
  'images/Water.webp',
  'images/WetSpongeNew.webp',
  'images/Bee_Hive.webp',
  'images/BeeHiveHoney.webp',
  'images/BlueCoralDebut.webp',
  'images/BrainCoralOld.webp',
  'images/BubbleCoralOld.webp',
  'images/CakeNew.webp',
  'images/ChainCommandBlockNew.webp',
  'images/Chiseled_Deepslate.webp',
  'images/Chorus_Flower_Dead_JE2.webp',
  'images/Chorus_Flower_JE2.webp',
  'images/CobblestoneNew.webp',
  'images/CommandBlockNew.webp',
  'images/CrimsonPlank.webp',
  'images/CrimsonStem.webp',
  'images/CrimsonStemBEVersion.webp',
  'images/Deepslate.webp',
  'images/DeepslateBricks.webp',
  'images/DeepslateDiamond.webp',
  'images/DeepslateGold.webp',
  'images/DeepslateLapis.webp',
  'images/DeepslateRedstone.webp',
  'images/DeepslateTiles.webp',
  'images/FireCoralOld.webp',
  'images/GenericDeadCoralBlockOld.webp',
  'images/HornCoralBE1.webp',
  'images/NewEmes.webp',
  'images/NewGoldOreText.webp',
  'images/NewIronOreText.webp',
  'images/RepeatingCommandBlockNew.webp',
  'images/PolishedBasalt.webp',
  'images/Smooth_Basalt.webp',
  'images/StoneNew.webp',
  'images/WarpedStem.webp',
  'images/WarpedStemBEVersion.webp',
  'images/NewFarmland.webp',
  'images/GrassPathNew.webp',
];


class _DeterministicRng {
  int _state;

  _DeterministicRng(int seed)
      : _state = (seed & 0xFFFFFFFF) == 0 ? 0x9E3779B9 : (seed & 0xFFFFFFFF);

  int _nextUint32() {
    var x = _state;
    x ^= (x << 13) & 0xFFFFFFFF;
    x ^= x >> 17;
    x ^= (x << 5) & 0xFFFFFFFF;
    x &= 0xFFFFFFFF;
    _state = x;
    return x;
  }

  int nextInt(int max) {
    if (max <= 1) return 0;
    return _nextUint32() % max;
  }
}


class GameBoard {
  final int code;
  final List<String> blocks;

  const GameBoard({required this.code, required this.blocks});

  static const int gridSize = 25;
  static const int minCode = 100000;
  static const int maxCode = 999999;

  static bool isValidCode(int code) => code >= minCode && code <= maxCode;

  static int generateCode() {
    final rng = Random();
    return minCode + rng.nextInt(maxCode - minCode + 1);
  }

  static GameBoard? fromCode(int code) {
    if (!isValidCode(code)) return null;

    final unique = <String>{};
    for (final path in kBlockAssets) {
      final trimmed = path.trim();
      if (trimmed.isNotEmpty) unique.add(trimmed);
    }
    if (unique.length < gridSize) return null;

    final ordered = unique.toList()..sort();
    final rng = _DeterministicRng(code);
    for (var i = ordered.length - 1; i > 0; i--) {
      final j = rng.nextInt(i + 1);
      final tmp = ordered[i];
      ordered[i] = ordered[j];
      ordered[j] = tmp;
    }

    return GameBoard(code: code, blocks: ordered.take(gridSize).toList());
  }
}


void main() {
  runApp(const GuessTheBlockApp());
}

class GuessTheBlockApp extends StatelessWidget {
  const GuessTheBlockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Guess The Block',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: kAccent,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: kSurfaceAlt,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          foregroundColor: Colors.white,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}


class _Background extends StatelessWidget {
  final String asset;

  const _Background({required this.asset});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        const DecoratedBox(decoration: BoxDecoration(gradient: kAppGradient)),
        Opacity(
          opacity: 0.22,
          child: Image.asset(
            asset,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                const SizedBox.shrink(),
          ),
        ),
        const DecoratedBox(decoration: BoxDecoration(color: Color(0x55000000))),
      ],
    );
  }
}

class _BlockImage extends StatelessWidget {
  final String path;

  const _BlockImage({required this.path});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      path,
      fit: BoxFit.cover,
      filterQuality: FilterQuality.medium,
      errorBuilder: (context, error, stackTrace) => Container(
        color: const Color(0xFF2A3138),
        alignment: Alignment.center,
        child: const Icon(
          Icons.broken_image_outlined,
          color: Colors.white38,
          size: 26,
        ),
      ),
    );
  }
}

class _HelpStep extends StatelessWidget {
  final String number;
  final String title;
  final String body;

  const _HelpStep({
    required this.number,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 28,
            height: 28,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: kAccentSoft,
              shape: BoxShape.circle,
            ),
            child: Text(
              number,
              style: const TextStyle(
                color: kAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  body,
                  style: const TextStyle(color: Colors.white70, height: 1.35),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> showHelpDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (BuildContext ctx) {
      return AlertDialog(
        title: const Row(
          children: <Widget>[
            Icon(Icons.help_outline_rounded, color: kAccent),
            SizedBox(width: 8),
            Text('How to play'),
          ],
        ),
        content: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: const <Widget>[
                _HelpStep(
                  number: '1',
                  title: 'Start or join a game',
                  body:
                      'Tap "New Game" to generate a 6-digit code and share it. '
                      'Your friend taps "Join Game" and enters the same code.',
                ),
                _HelpStep(
                  number: '2',
                  title: 'Same board for both players',
                  body:
                      'The code seeds the board, so both players see the same '
                      '25 blocks in the same order.',
                ),
                _HelpStep(
                  number: '3',
                  title: 'Pick your secret block',
                  body:
                      'Tap one block and confirm it. Keep it hidden — your '
                      'friend is trying to guess it.',
                ),
                _HelpStep(
                  number: '4',
                  title: 'Ask questions and eliminate',
                  body:
                      'Take turns asking yes/no questions. Tap a block to mark '
                      'it eliminated (tap again to undo). "Reset marks" clears '
                      'your board.',
                ),
                _HelpStep(
                  number: '5',
                  title: 'Guess to win',
                  body:
                      'When you are confident, say the block name out loud. '
                      'First correct guess wins!',
                ),
              ],
            ),
          ),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Got it'),
          ),
        ],
      );
    },
  );
}


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _startNewGame(BuildContext context) {
    final int code = GameBoard.generateCode();
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => GameScreen(code: code, isHost: true),
      ),
    );
  }

  void _joinGame(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const JoinGameScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Guess The Block',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: <Widget>[
          IconButton(
            tooltip: 'How to play',
            icon: const Icon(Icons.help_outline_rounded),
            onPressed: () => showHelpDialog(context),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Stack(
        children: <Widget>[
          const Positioned.fill(child: _Background(asset: 'images/z.png')),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(top: kToolbarHeight),
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 460),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Image.asset(
                          'images/homescreenimage.png',
                          height: 150,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                            height: 150,
                            width: 150,
                            decoration: const BoxDecoration(
                              color: kAccentSoft,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.grid_view_rounded,
                              size: 64,
                              color: kAccent,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Guess The Block',
                          style: TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'A two-player Minecraft block guessing duel',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white70, fontSize: 15),
                        ),
                        const SizedBox(height: 40),
                        _MenuButton(
                          icon: Icons.play_arrow_rounded,
                          title: 'New Game',
                          subtitle: 'Create a code and share it',
                          primary: true,
                          onPressed: () => _startNewGame(context),
                        ),
                        const SizedBox(height: 14),
                        _MenuButton(
                          icon: Icons.group_add_rounded,
                          title: 'Join Game',
                          subtitle: "Enter a friend's code",
                          onPressed: () => _joinGame(context),
                        ),
                        const SizedBox(height: 14),
                        _MenuButton(
                          icon: Icons.menu_book_rounded,
                          title: 'How to Play',
                          subtitle: 'Rules and tips',
                          onPressed: () => showHelpDialog(context),
                        ),
                        const SizedBox(height: 32),
                        const Text(
                          'Tip: the code recreates the board on both devices, '
                          'but secret picks and elimination marks stay local.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white54, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onPressed;
  final bool primary;

  const _MenuButton({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onPressed,
    this.primary = false,
  });

  @override
  Widget build(BuildContext context) {
    final Color bg = primary ? kAccentSoft : kSurface;
    final Color accent = primary ? kAccent : Colors.white70;

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onPressed,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: primary ? kAccentSoft : Colors.white12,
              width: 1.5,
            ),
          ),
          child: Row(
            children: <Widget>[
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: primary ? kAccent : Colors.white10,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: primary ? Colors.black : Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Colors.white60,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: accent),
            ],
          ),
        ),
      ),
    );
  }
}


class JoinGameScreen extends StatefulWidget {
  const JoinGameScreen({super.key});

  @override
  State<JoinGameScreen> createState() => _JoinGameScreenState();
}

class _JoinGameScreenState extends State<JoinGameScreen> {
  final TextEditingController _controller = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _join() {
    FocusScope.of(context).unfocus();
    final String text = _controller.text.trim();

    if (text.isEmpty) {
      setState(() => _error = 'Please enter a game code.');
      return;
    }
    if (text.length != 6) {
      setState(() => _error = 'Game codes are exactly 6 digits.');
      return;
    }
    final int? code = int.tryParse(text);
    if (code == null || !GameBoard.isValidCode(code)) {
      setState(() => _error = 'That code is not valid. Check it and try again.');
      return;
    }

    setState(() => _error = null);
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => GameScreen(code: code, isHost: false),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(title: const Text('Join Game')),
      body: Stack(
        children: <Widget>[
          const Positioned.fill(
            child: _Background(asset: 'images/Guess The Build (3).png'),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(top: kToolbarHeight),
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 440),
                    child: Card(
                      color: kSurface,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: const BorderSide(color: Colors.white12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: <Widget>[
                            const Icon(
                              Icons.login_rounded,
                              size: 42,
                              color: kAccent,
                            ),
                            const SizedBox(height: 14),
                            const Text(
                              'Enter the game code',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              "Ask your friend for the 6-digit code shown on "
                              "their game screen.",
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.white70),
                            ),
                            const SizedBox(height: 22),
                            TextField(
                              controller: _controller,
                              autofocus: true,
                              keyboardType: TextInputType.number,
                              inputFormatters: <TextInputFormatter>[
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(6),
                              ],
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 26,
                                letterSpacing: 10,
                                fontWeight: FontWeight.bold,
                              ),
                              decoration: InputDecoration(
                                hintText: '000000',
                                errorText: _error,
                                errorMaxLines: 2,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 18,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onSubmitted: (_) => _join(),
                            ),
                            const SizedBox(height: 22),
                            FilledButton(
                              onPressed: _join,
                              style: FilledButton.styleFrom(
                                backgroundColor: kAccent,
                                foregroundColor: Colors.black,
                                padding: const EdgeInsets.symmetric(vertical: 16),
                              ),
                              child: const Text(
                                'Join Game',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


enum GamePhase { loading, error, selectingSecret, playing }

class GameScreen extends StatefulWidget {
  final int code;
  final bool isHost;

  const GameScreen({super.key, required this.code, this.isHost = true});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  GamePhase _phase = GamePhase.loading;
  GameBoard? _board;
  String? _errorMessage;

  int? _draftSecret;

  int? _secretIndex;

  final Set<int> _eliminated = <int>{};

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    setState(() {
      _phase = GamePhase.loading;
      _errorMessage = null;
      _board = null;
      _draftSecret = null;
      _secretIndex = null;
      _eliminated.clear();
    });

    await Future<void>.delayed(const Duration(milliseconds: 220));
    if (!mounted) return;

    final GameBoard? board = GameBoard.fromCode(widget.code);
    if (!mounted) return;

    if (board == null) {
      setState(() {
        _phase = GamePhase.error;
        _errorMessage =
            'Could not build a board for code ${widget.code}. '
            'The code may be invalid, or there are not enough unique block '
            'images in the assets folder (at least ${GameBoard.gridSize} are '
            'required).';
      });
      return;
    }

    setState(() {
      _board = board;
      _phase = GamePhase.selectingSecret;
    });
  }


  Future<void> _copyCode() async {
    final GameBoard? board = _board;
    if (board == null) return;
    await Clipboard.setData(ClipboardData(text: '${board.code}'));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Game code copied to clipboard'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _onTileTap(int index) {
    if (_phase == GamePhase.selectingSecret) {
      setState(() => _draftSecret = index);
      return;
    }
    if (_phase == GamePhase.playing) {
      setState(() {
        if (!_eliminated.add(index)) {
          _eliminated.remove(index);
        }
      });
    }
  }

  void _resetMarks() {
    if (_eliminated.isEmpty) return;
    setState(_eliminated.clear);
  }

  Future<void> _confirmSecret() async {
    final int? index = _draftSecret;
    final GameBoard? board = _board;
    if (index == null || board == null) return;

    final bool? ok = await showDialog<bool>(
      context: context,
      builder: (BuildContext ctx) {
        return AlertDialog(
          title: const Text('Lock in your secret block?'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              SizedBox(
                width: 120,
                height: 120,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: _BlockImage(path: board.blocks[index]),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'You cannot change your secret block after confirming.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Back'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Confirm'),
            ),
          ],
        );
      },
    );

    if (ok == true && mounted) {
      setState(() {
        _secretIndex = index;
        _draftSecret = null;
        _phase = GamePhase.playing;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Secret block locked in. Good luck!'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  Future<bool> _confirmLeave() async {
    final bool? leave = await showDialog<bool>(
      context: context,
      builder: (BuildContext ctx) {
        return AlertDialog(
          title: const Text('Leave game?'),
          content: const Text(
            'Your secret block and elimination marks will be lost. You can '
            'rejoin later with the same code to get the identical board.',
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Stay'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: kDanger),
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Leave'),
            ),
          ],
        );
      },
    );
    return leave ?? false;
  }


  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result) async {
        if (didPop) return;
        final bool leave = await _confirmLeave();
        if (leave && mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          title: const Text(
            'Guess The Block',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          actions: <Widget>[
            IconButton(
              tooltip: 'How to play',
              icon: const Icon(Icons.help_outline_rounded),
              onPressed: () => showHelpDialog(context),
            ),
            const SizedBox(width: 8),
          ],
        ),
        body: Stack(
          children: <Widget>[
            const Positioned.fill(child: _Background(asset: 'images/bg.jpg')),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(top: kToolbarHeight),
                child: _buildBody(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    switch (_phase) {
      case GamePhase.loading:
        return _buildLoading();
      case GamePhase.error:
        return _buildError();
      case GamePhase.selectingSecret:
      case GamePhase.playing:
        return _buildGame(context);
    }
  }

  Widget _buildLoading() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const <Widget>[
          SizedBox(
            width: 48,
            height: 48,
            child: CircularProgressIndicator(color: kAccent, strokeWidth: 3),
          ),
          SizedBox(height: 16),
          Text(
            'Preparing board…',
            style: TextStyle(color: Colors.white70, fontSize: 15),
          ),
        ],
      ),
    );
  }

  Widget _buildError() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const Icon(Icons.error_outline_rounded,
                  color: kDanger, size: 48),
              const SizedBox(height: 16),
              const Text(
                'Something went wrong',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                _errorMessage ?? 'Unknown error.',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Back'),
                  ),
                  const SizedBox(width: 12),
                  FilledButton(
                    onPressed: _initialize,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGame(BuildContext context) {
    final GameBoard board = _board!;
    final bool selecting = _phase == GamePhase.selectingSecret;

    return Column(
      children: <Widget>[
        _buildCodeBanner(board),
        if (selecting) _buildSelectionBanner(),
        Expanded(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: 640,
                  maxHeight: 640,
                ),
                child: AspectRatio(
                  aspectRatio: 1,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0x59000000),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: Colors.white24, width: 1.5),
                    ),
                    child: GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 5,
                        mainAxisSpacing: 8,
                        crossAxisSpacing: 8,
                      ),
                      itemCount: board.blocks.length,
                      itemBuilder: (BuildContext context, int index) {
                        return _BlockTile(
                          imagePath: board.blocks[index],
                          eliminated: _eliminated.contains(index),
                          isSecret: _secretIndex == index,
                          isDraft: selecting && _draftSecret == index,
                          onTap: () => _onTileTap(index),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        _buildControls(selecting),
      ],
    );
  }

  Widget _buildCodeBanner(GameBoard board) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: kSurface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white12),
              ),
              child: Row(
                children: <Widget>[
                  const Icon(Icons.vpn_key_rounded,
                      size: 18, color: kAccent),
                  const SizedBox(width: 10),
                  Text(
                    widget.isHost ? 'Your code' : 'Joined code',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Flexible(
                    child: Text(
                      '${board.code}',
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 4,
                        color: kGold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            tooltip: 'Copy code',
            onPressed: _copyCode,
            icon: const Icon(Icons.copy_rounded),
          ),
          Tooltip(
            message:
                'The code recreates the same board on both devices. Secret '
                'picks and elimination marks stay on this device.',
            child: Icon(
              Icons.info_outline_rounded,
              size: 18,
              color: Colors.white.withAlpha(140),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectionBanner() {
    final bool hasDraft = _draftSecret != null;
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 6, 16, 4),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: kAccentSoft,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kAccentSoft),
      ),
      child: Row(
        children: <Widget>[
          const Icon(Icons.touch_app_rounded, color: kAccent, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              hasDraft
                  ? 'Looks good? Confirm to lock in your secret block.'
                  : 'Tap a block to choose your secret block. Keep it hidden '
                      'from your friend!',
              style: const TextStyle(fontSize: 13.5),
            ),
          ),
          if (hasDraft) ...<Widget>[
            const SizedBox(width: 12),
            FilledButton(
              onPressed: _confirmSecret,
              style: FilledButton.styleFrom(
                backgroundColor: kAccent,
                foregroundColor: Colors.black,
                visualDensity: VisualDensity.compact,
              ),
              child: const Text('Confirm Secret'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildControls(bool selecting) {
    final bool playing = _phase == GamePhase.playing;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Wrap(
              spacing: 12,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: <Widget>[
                OutlinedButton.icon(
                  onPressed:
                      playing && _eliminated.isNotEmpty ? _resetMarks : null,
                  icon: const Icon(Icons.restart_alt_rounded, size: 18),
                  label: const Text('Reset marks'),
                ),
                if (playing)
                  Text(
                    '${_eliminated.length} / ${GameBoard.gridSize} eliminated',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),
                if (selecting)
                  const Text(
                    'Selecting secret…',
                    style: TextStyle(color: kAccent, fontSize: 13),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          FilledButton.tonalIcon(
            onPressed: () async {
              final bool leave = await _confirmLeave();
              if (leave && mounted) {
                Navigator.of(context).pop();
              }
            },
            icon: const Icon(Icons.logout_rounded, size: 18),
            label: const Text('Exit'),
          ),
        ],
      ),
    );
  }
}


class _BlockTile extends StatefulWidget {
  final String imagePath;
  final bool eliminated;
  final bool isSecret;
  final bool isDraft;
  final VoidCallback onTap;

  const _BlockTile({
    required this.imagePath,
    required this.eliminated,
    required this.isSecret,
    required this.isDraft,
    required this.onTap,
  });

  @override
  State<_BlockTile> createState() => _BlockTileState();
}

class _BlockTileState extends State<_BlockTile> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final Color borderColor;
    final double borderWidth;

    if (widget.isSecret) {
      borderColor = kGold;
      borderWidth = 3;
    } else if (widget.isDraft) {
      borderColor = kAccent;
      borderWidth = 3;
    } else if (widget.eliminated) {
      borderColor = kDanger;
      borderWidth = 1.5;
    } else if (_hover) {
      borderColor = Colors.white70;
      borderWidth = 1.5;
    } else {
      borderColor = Colors.white24;
      borderWidth = 1.5;
    }

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _hover ? 1.03 : 1.0,
          duration: const Duration(milliseconds: 120),
          curve: Curves.easeOut,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            decoration: BoxDecoration(
              color: kSurfaceAlt,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: borderColor, width: borderWidth),
              boxShadow: _hover
                  ? const <BoxShadow>[
                      BoxShadow(color: Color(0x33000000), blurRadius: 10),
                    ]
                  : null,
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              fit: StackFit.expand,
              children: <Widget>[
                _BlockImage(path: widget.imagePath),
                if (widget.eliminated)
                  const ColoredBox(color: Color(0xB8000000)),
                if (widget.eliminated)
                  const Center(
                    child: Icon(Icons.close_rounded, color: kDanger, size: 30),
                  ),
                if (widget.isSecret || widget.isDraft)
                  Positioned(
                    top: 4,
                    right: 4,
                    child: Container(
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        color: widget.isSecret ? kGold : kAccent,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        widget.isSecret
                            ? Icons.star_rounded
                            : Icons.check_rounded,
                        size: 14,
                        color: Colors.black,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}