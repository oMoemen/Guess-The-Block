// lib/main.dart
//
// Guess The Block v3 — two-player Minecraft block guessing game.
//
// IMPORTANT: No backend. A game code deterministically rebuilds the same board
// (same grid size, same block layout) on both devices. Secret picks,
// elimination marks and turns are entirely local. Players still talk to each
// other out-of-band to ask questions.

import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ============================================================================
// THEME
// ============================================================================

const Color kAccent = Color(0xFF00FF00);
const Color kAccentSoft = Color(0x1A00FF00);
const Color kAccentBorder = Color(0x6600FF00);
const Color kDanger = Color(0xFFFF5555);
const Color kGold = Color(0xFFFFCC44);
const Color kSurface = Color(0xFF1A1F23);
const Color kSurfaceAlt = Color(0xFF0D1012);
const Color kBorder = Color(0xFF2A3338);

const RoundedRectangleBorder kSquareBorder = RoundedRectangleBorder();

const LinearGradient kAppGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: <Color>[Color(0xFF14201A), Color(0xFF05070A)],
);

const String kFontFamily = 'Minecraft';

// ============================================================================
// BLOCK ASSETS
// ============================================================================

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

// ============================================================================
// CANONICAL BLOCK NAMES
// ============================================================================
// Every unique image path must have an entry here. Names are the standard
// Minecraft block names, with filename artifacts (New, JE1, BE1, copy,
// version numbers) stripped. Both sides of the "copy" duplicates are mapped
// to the same block name on purpose.

const Map<String, String> kBlockNames = <String, String>{
  'images/DropperNew.webp': 'Dropper',
  'images/AncientDebris.webp': 'Ancient Debris',
  'images/1.17DiamondOre.webp': 'Diamond Ore',
  'images/AndesiteNew.webp': 'Andesite',
  'images/AnvilNew.webp': 'Anvil',
  'images/AzaleaLeaves.webp': 'Azalea Leaves',
  'images/Basalt.webp': 'Basalt',
  'images/Bed.webp': 'Bed',
  'images/BedrockNew.webp': 'Bedrock',
  'images/Bee_nest.webp': 'Bee Nest',
  'images/BeeNestFull.webp': 'Bee Nest (Full)',
  'images/BlastFurnace.webp': 'Blast Furnace',
  'images/Block_of_Coal.webp': 'Block of Coal',
  'images/BlockOfDiamondNew.webp': 'Block of Diamond',
  'images/BlockOfEmeraldNew.webp': 'Block of Emerald',
  'images/BlockOfGoldNew.webp': 'Block of Gold',
  'images/BlockOfNetherite.webp': 'Block of Netherite',
  'images/BlockOfQuartzNew.webp': 'Block of Quartz',
  'images/Blue_IceZ.webp': 'Blue Ice',
  'images/BookshelfNew.webp': 'Bookshelf',
  'images/BrewingStandNew.webp': 'Brewing Stand',
  'images/Bricks.webp': 'Bricks',
  'images/BrownMushroomBlockNew.webp': 'Brown Mushroom Block',
  'images/CauldronNew.webp': 'Cauldron',
  'images/Chest.webp': 'Chest',
  'images/ChiseledSandstone.webp': 'Chiseled Sandstone',
  'images/ClayBlockNew.webp': 'Clay',
  'images/CoalOreNew.webp': 'Coal Ore',
  'images/Coarse_Dirt.webp': 'Coarse Dirt',
  'images/Copper_Ore_New.webp': 'Copper Ore',
  'images/CopperBlockJE1.webp': 'Block of Copper',
  'images/CrackedStoneBricksNew.webp': 'Cracked Stone Bricks',
  'images/CraftingTableNew.webp': 'Crafting Table',
  'images/Crying_Obsidian.webp': 'Crying Obsidian',
  'images/CutRedSandstoneNew.webp': 'Cut Red Sandstone',
  'images/CutSandstone.webp': 'Cut Sandstone',
  'images/DarkPrismarineNew.webp': 'Dark Prismarine',
  'images/DaylightDetectorInverted.webp': 'Daylight Detector (Inverted)',
  'images/DioriteNew.webp': 'Diorite',
  'images/Dirt.webp': 'Dirt',
  'images/DispenserNew.webp': 'Dispenser',
  'images/Dragon_Egg.webp': 'Dragon Egg',
  'images/DriedKelpBlock.webp': 'Dried Kelp Block',
  'images/EnchantmentTableNew.webp': 'Enchanting Table',
  'images/End_Stone_Bricks_new.webp': 'End Stone Bricks',
  'images/EnderChestNew.webp': 'Ender Chest',
  'images/EndPortalFrame.webp': 'End Portal Frame',
  'images/EndStoneNew.webp': 'End Stone',
  'images/Fence_Gate.webp': 'Fence Gate',
  'images/FletchingTable.webp': 'Fletching Table',
  'images/FurnaceNew.webp': 'Furnace',
  'images/GlassNew.webp': 'Glass',
  'images/GlassPaneNew.webp': 'Glass Pane',
  'images/Glowstone.webp': 'Glowstone',
  'images/GraniteNew.webp': 'Granite',
  'images/Grimstone_JE1.webp': 'Grimstone',
  'images/Grindstone.webp': 'Grindstone',
  'images/HoneyBlockV2.webp': 'Honey Block',
  'images/HoneycombBlock.webp': 'Honeycomb Block',
  'images/HopperNew.webp': 'Hopper',
  'images/IceNew.webp': 'Ice',
  'images/Iron_Bars_Image.webp': 'Iron Bars',
  'images/IronBlockNew.webp': 'Block of Iron',
  'images/JackOLanternNew.webp': "Jack o'Lantern",
  'images/JukeBoxNew.webp': 'Jukebox',
  'images/LapisLazuliBlockNew.webp': 'Block of Lapis Lazuli',
  'images/LavaCurrent.webp': 'Lava',
  'images/Lever.webp': 'Lever',
  'images/LitBlastFurnace.webp': 'Blast Furnace (Lit)',
  'images/LitSmoker.webp': 'Smoker (Lit)',
  'images/Lodestone.webp': 'Lodestone',
  'images/Loom.webp': 'Loom',
  'images/MelonNew.webp': 'Melon',
  'images/MobSpawnerNew.webp': 'Monster Spawner',
  'images/Moss_Block.webp': 'Moss Block',
  'images/MossyCobblestoneNew.webp': 'Mossy Cobblestone',
  'images/mycelium.webp': 'Mycelium',
  'images/NetherBrickNew.webp': 'Nether Bricks',
  'images/NetherGoldOreNew.webp': 'Nether Gold Ore',
  'images/NetherGrassBlueNew.webp': 'Warped Nylium',
  'images/NetherQuartzOreNew.webp': 'Nether Quartz Ore',
  'images/NetherrackNew.webp': 'Netherrack',
  'images/New_Cactus.webp': 'Cactus',
  'images/Note_Block.webp': 'Note Block',
  'images/ObserverNew.webp': 'Observer',
  'images/Obsidian.webp': 'Obsidian',
  'images/PolishedAndesiteNew (1).webp': 'Polished Andesite',
  'images/Polished_Diorite.webp': 'Polished Diorite',
  'images/PolishedGraniteNew.webp': 'Polished Granite',
  'images/PowderSnow.webp': 'Powder Snow',
  'images/PrismarineBrickNew.webp': 'Prismarine Bricks',
  'images/PumpkinNew.webp': 'Pumpkin',
  'images/RedChiseledSandstoneNew.webp': 'Chiseled Red Sandstone',
  'images/RedMushroomBlockNew.webp': 'Red Mushroom Block',
  'images/RedNetherGrassNew.webp': 'Crimson Nylium',
  'images/RedSandNew.webp': 'Red Sand',
  'images/RedSandstoneNew copy.webp': 'Red Sandstone',
  'images/RedSandstoneNew.webp': 'Red Sandstone',
  'images/RedstoneBlockNew.webp': 'Block of Redstone',
  'images/RedstoneLampNew.webp': 'Redstone Lamp',
  'images/RedstoneOreNew.webp': 'Redstone Ore',
  'images/SandNew.webp': 'Sand',
  'images/SandstoneNew.webp': 'Sandstone',
  'images/SeaLantern.webp': 'Sea Lantern',
  'images/SlimeBlockNew copy.webp': 'Slime Block',
  'images/SmithingTable.webp': 'Smithing Table',
  'images/SmokerOff.webp': 'Smoker',
  'images/SmoothQuartz.webp': 'Smooth Quartz Block',
  'images/SnowBlockNew.webp': 'Snow Block',
  'images/SpongeNew.webp': 'Sponge',
  'images/StandingScaffolding.webp': 'Scaffolding',
  'images/StoneBricksNew.webp': 'Stone Bricks',
  'images/Stonecutter.webp': 'Stonecutter',
  'images/SugerCaneNew.webp': 'Sugar Cane',
  'images/TargetBlock.webp': 'Target',
  'images/TNTNew.webp': 'TNT',
  'images/UnnamedLightBlock.webp': 'Light Block',
  'images/Water.webp': 'Water',
  'images/WetSpongeNew.webp': 'Wet Sponge',
  'images/Bee_Hive.webp': 'Beehive',
  'images/BeeHiveHoney.webp': 'Beehive (Full)',
  'images/BlueCoralDebut.webp': 'Tube Coral Block',
  'images/BrainCoralOld.webp': 'Brain Coral Block',
  'images/BubbleCoralOld.webp': 'Bubble Coral Block',
  'images/CakeNew.webp': 'Cake',
  'images/ChainCommandBlockNew.webp': 'Chain Command Block',
  'images/Chiseled_Deepslate.webp': 'Chiseled Deepslate',
  'images/Chorus_Flower_Dead_JE2.webp': 'Dead Chorus Flower',
  'images/Chorus_Flower_JE2.webp': 'Chorus Flower',
  'images/CobblestoneNew.webp': 'Cobblestone',
  'images/CommandBlockNew.webp': 'Command Block',
  'images/CrimsonPlank.webp': 'Crimson Planks',
  'images/CrimsonStem.webp': 'Crimson Stem',
  'images/CrimsonStemBEVersion.webp': 'Crimson Hyphae',
  'images/Deepslate.webp': 'Deepslate',
  'images/DeepslateBricks.webp': 'Deepslate Bricks',
  'images/DeepslateDiamond.webp': 'Deepslate Diamond Ore',
  'images/DeepslateGold.webp': 'Deepslate Gold Ore',
  'images/DeepslateLapis.webp': 'Deepslate Lapis Lazuli Ore',
  'images/DeepslateRedstone.webp': 'Deepslate Redstone Ore',
  'images/DeepslateTiles.webp': 'Deepslate Tiles',
  'images/FireCoralOld.webp': 'Fire Coral Block',
  'images/GenericDeadCoralBlockOld.webp': 'Dead Coral Block',
  'images/HornCoralBE1.webp': 'Horn Coral Block',
  'images/NewEmes.webp': 'Emerald Ore',
  'images/NewGoldOreText.webp': 'Gold Ore',
  'images/NewIronOreText.webp': 'Iron Ore',
  'images/RepeatingCommandBlockNew.webp': 'Repeating Command Block',
  'images/PolishedBasalt.webp': 'Polished Basalt',
  'images/Smooth_Basalt.webp': 'Smooth Basalt',
  'images/StoneNew.webp': 'Stone',
  'images/WarpedStem.webp': 'Warped Stem',
  'images/WarpedStemBEVersion.webp': 'Warped Hyphae',
  'images/NewFarmland.webp': 'Farmland',
  'images/GrassPathNew.webp': 'Dirt Path',
};

/// Look up a canonical name for [path], with a safe fallback for any path that
/// is not in [kBlockNames].
String blockName(String path) {
  final known = kBlockNames[path];
  if (known != null) return known;
  var name = path;
  final slash = name.lastIndexOf('/');
  if (slash >= 0) name = name.substring(slash + 1);
  final dot = name.lastIndexOf('.');
  if (dot > 0) name = name.substring(0, dot);
  name = name.replaceAll(' copy', '').trim();
  if (name.isEmpty) return 'Unknown Block';
  return name;
}

// ============================================================================
// DETERMINISTIC RNG
// ============================================================================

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

// ============================================================================
// BOARD & CODES
// ============================================================================

class GameBoard {
  static const int minGridSize = 2;
  static const int maxGridSize = 10;

  final int code;
  final int gridSize;
  final List<String> blocks;

  const GameBoard({
    required this.code,
    required this.gridSize,
    required this.blocks,
  });

  int get cellCount => gridSize * gridSize;

  /// Sizes 2-9 → 7-digit codes (2xxxxxx..9xxxxxx). Size 10 → 8-digit codes
  /// (10000000..10999999). This makes the grid size part of the code and
  /// unambiguous.
  static int? gridSizeFromCode(int code) {
    if (code <= 0) return null;
    final prefix = code ~/ 1000000;
    if (prefix >= minGridSize && prefix <= maxGridSize) return prefix;
    return null;
  }

  static bool isValidCode(int code) => gridSizeFromCode(code) != null;

  /// Generates a code for [gridSize]. Sizes 2-9 produce 7-digit codes,
  /// size 10 produces an 8-digit code beginning with `1`.
  static int generateCode(int gridSize) {
    assert(gridSize >= minGridSize && gridSize <= maxGridSize);
    final seed = Random().nextInt(1000000);
    return gridSize * 1000000 + seed;
  }

  /// Validates and parses a user-entered code string.
  static int? tryParseCode(String text) {
    final t = text.trim();
    if (t.length != 7 && t.length != 8) return null;
    for (var i = 0; i < t.length; i++) {
      final c = t.codeUnitAt(i);
      if (c < 0x30 || c > 0x39) return null;
    }
    final parsed = int.tryParse(t);
    if (parsed == null) return null;
    return isValidCode(parsed) ? parsed : null;
  }

  /// Builds the deterministic board for [code], or returns `null` when the
  /// code is invalid or the pool of unique images is too small.
  static GameBoard? fromCode(int code) {
    final size = gridSizeFromCode(code);
    if (size == null) return null;
    final needed = size * size;

    final unique = <String>{};
    for (final p in kBlockAssets) {
      final t = p.trim();
      if (t.isNotEmpty) unique.add(t);
    }
    if (unique.length < needed) return null;

    final ordered = unique.toList()..sort();
    final rng = _DeterministicRng(code);
    for (var i = ordered.length - 1; i > 0; i--) {
      final j = rng.nextInt(i + 1);
      final tmp = ordered[i];
      ordered[i] = ordered[j];
      ordered[j] = tmp;
    }

    return GameBoard(
      code: code,
      gridSize: size,
      blocks: ordered.take(needed).toList(),
    );
  }
}

// ============================================================================
// SETTINGS
// ============================================================================

class AppSettings {
  /// `null` means "ask each time" when starting a new game.
  final int? defaultGridSize;
  final bool showBlockNames;
  final bool soundEnabled;
  final bool confirmLeave;
  final bool confirmReset;

  const AppSettings({
    this.defaultGridSize,
    this.showBlockNames = false,
    this.soundEnabled = true,
    this.confirmLeave = true,
    this.confirmReset = true,
  });

  static const Object _unset = Object();

  AppSettings copyWith({
    Object? defaultGridSize = _unset,
    bool? showBlockNames,
    bool? soundEnabled,
    bool? confirmLeave,
    bool? confirmReset,
  }) {
    return AppSettings(
      defaultGridSize: identical(defaultGridSize, _unset)
          ? this.defaultGridSize
          : defaultGridSize as int?,
      showBlockNames: showBlockNames ?? this.showBlockNames,
      soundEnabled: soundEnabled ?? this.soundEnabled,
      confirmLeave: confirmLeave ?? this.confirmLeave,
      confirmReset: confirmReset ?? this.confirmReset,
    );
  }

  static const String _kGrid = 'v3.defaultGridSize';
  static const String _kNames = 'v3.showBlockNames';
  static const String _kSound = 'v3.soundEnabled';
  static const String _kLeave = 'v3.confirmLeave';
  static const String _kReset = 'v3.confirmReset';

  static Future<AppSettings> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final rawSize = prefs.getInt(_kGrid);
      final validSize =
          (rawSize != null && rawSize >= 2 && rawSize <= 10) ? rawSize : null;
      return AppSettings(
        defaultGridSize: validSize,
        showBlockNames: prefs.getBool(_kNames) ?? false,
        soundEnabled: prefs.getBool(_kSound) ?? true,
        confirmLeave: prefs.getBool(_kLeave) ?? true,
        confirmReset: prefs.getBool(_kReset) ?? true,
      );
    } catch (_) {
      return const AppSettings();
    }
  }

  Future<void> save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (defaultGridSize == null) {
        await prefs.remove(_kGrid);
      } else {
        await prefs.setInt(_kGrid, defaultGridSize!);
      }
      await prefs.setBool(_kNames, showBlockNames);
      await prefs.setBool(_kSound, soundEnabled);
      await prefs.setBool(_kLeave, confirmLeave);
      await prefs.setBool(_kReset, confirmReset);
    } catch (_) {/* best effort */}
  }
}

final ValueNotifier<AppSettings> settingsNotifier =
    ValueNotifier<AppSettings>(const AppSettings());

// ============================================================================
// ENTRY POINT
// ============================================================================

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  settingsNotifier.value = await AppSettings.load();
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
        fontFamily: kFontFamily,
        colorScheme: const ColorScheme.dark(
          primary: kAccent,
          onPrimary: Colors.black,
          secondary: kAccent,
          onSecondary: Colors.black,
          surface: kSurface,
          onSurface: Colors.white,
          error: kDanger,
          onError: Colors.white,
        ),
        scaffoldBackgroundColor: kSurfaceAlt,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          foregroundColor: Colors.white,
        ),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.zero),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.zero),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.zero,
            borderSide: BorderSide(color: kAccent, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.zero,
            borderSide: BorderSide(color: kDanger),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.zero,
            borderSide: BorderSide(color: kDanger, width: 2),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(shape: kSquareBorder),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(shape: kSquareBorder),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(shape: kSquareBorder),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(shape: kSquareBorder),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

// ============================================================================
// SHARED HELPERS
// ============================================================================

Future<void> playClick() async {
  if (!settingsNotifier.value.soundEnabled) return;
  try {
    await SystemSound.play(SystemSoundType.click);
  } catch (_) {/* ignore */}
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
          opacity: 0.20,
          child: Image.asset(
            asset,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => const SizedBox.shrink(),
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
      errorBuilder: (_, __, ___) => Container(
        color: const Color(0xFF232A30),
        alignment: Alignment.center,
        child: const Icon(
          Icons.broken_image_outlined,
          color: Colors.white24,
          size: 22,
        ),
      ),
    );
  }
}

Future<T?> showAppDialog<T>({
  required BuildContext context,
  required Widget title,
  required Widget content,
  required List<Widget> actions,
  bool barrierDismissible = true,
}) {
  return showDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    builder: (ctx) => AlertDialog(
      shape: kSquareBorder,
      backgroundColor: kSurface,
      title: title,
      content: content,
      actions: actions,
    ),
  );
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
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 26,
            height: 26,
            alignment: Alignment.center,
            color: kAccentSoft,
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
                const SizedBox(height: 3),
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
  return showAppDialog<void>(
    context: context,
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
              title: 'Create or join',
              body:
                  'Tap "New Game" to create a game at your preferred size (or '
                  'pick one on the spot), then share the 7 or 8 digit code. '
                  'Your friend taps "Join Game" and enters that code.',
            ),
            _HelpStep(
              number: '2',
              title: 'Same board, both sides',
              body:
                  'The leading digit(s) of the code are the grid size. The '
                  'remaining six digits seed the shuffle, so both players '
                  'see the exact same blocks in the same positions.',
            ),
            _HelpStep(
              number: '3',
              title: 'Pick your secret',
              body:
                  'Tap one block to draft your choice. You can change it '
                  'before you confirm. Once confirmed, your secret is '
                  'locked for this game.',
            ),
            _HelpStep(
              number: '4',
              title: 'Ask and eliminate',
              body:
                  'Take turns asking yes/no questions. Tap blocks to mark '
                  'them eliminated (tap again to undo). Your marks stay on '
                  'your own device.',
            ),
            _HelpStep(
              number: '5',
              title: 'Win',
              body:
                  'When you are confident, name the other player\'s block '
                  'out loud. First correct guess wins!',
            ),
          ],
        ),
      ),
    ),
    actions: <Widget>[
      TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: const Text('Got it'),
      ),
    ],
  );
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
    return Material(
      color: bg,
      child: InkWell(
        onTap: () {
          playClick();
          onPressed();
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            border: Border.all(
              color: primary ? kAccentBorder : kBorder,
              width: 1.5,
            ),
          ),
          child: Row(
            children: <Widget>[
              Container(
                width: 42,
                height: 42,
                color: primary ? kAccent : Colors.white10,
                alignment: Alignment.center,
                child: Icon(
                  icon,
                  color: primary ? Colors.black : Colors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 17,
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
              Icon(
                Icons.chevron_right_rounded,
                color: primary ? kAccent : Colors.white70,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// HOME
// ============================================================================

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _newGame(BuildContext context) {
    final pref = settingsNotifier.value.defaultGridSize;
    if (pref != null && pref >= GameBoard.minGridSize && pref <= GameBoard.maxGridSize) {
      final code = GameBoard.generateCode(pref);
      Navigator.of(context).push(MaterialPageRoute<void>(
        builder: (_) => GameScreen(code: code, isHost: true),
      ));
    } else {
      Navigator.of(context).push(MaterialPageRoute<void>(
        builder: (_) => const NewGameSetupScreen(),
      ));
    }
  }

  void _joinGame(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const JoinGameScreen()),
    );
  }

  void _openSettings(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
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
                          'images/guesstheblockicon.png',
                          height: 140,
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => Container(
                            height: 140,
                            width: 140,
                            color: kAccentSoft,
                            alignment: Alignment.center,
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
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'A two-player Minecraft block guessing duel',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                        const SizedBox(height: 32),
                        _MenuButton(
                          icon: Icons.play_arrow_rounded,
                          title: 'New Game',
                          subtitle: 'Create a code and share it',
                          primary: true,
                          onPressed: () => _newGame(context),
                        ),
                        const SizedBox(height: 12),
                        _MenuButton(
                          icon: Icons.group_add_rounded,
                          title: 'Join Game',
                          subtitle: "Enter a friend's code",
                          onPressed: () => _joinGame(context),
                        ),
                        const SizedBox(height: 12),
                        _MenuButton(
                          icon: Icons.settings_rounded,
                          title: 'Settings',
                          subtitle: 'Grid size, labels, sound, confirmations',
                          onPressed: () => _openSettings(context),
                        ),
                        const SizedBox(height: 28),
                        const Text(
                          'The code recreates the same board on both devices. '
                          'Secret picks and marks stay local, so ask your '
                          'questions out loud or over voice chat.',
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

// ============================================================================
// SETTINGS
// ============================================================================

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static void _update(AppSettings s) {
    settingsNotifier.value = s;
    s.save();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppSettings>(
      valueListenable: settingsNotifier,
      builder: (context, settings, _) {
        return Scaffold(
          extendBodyBehindAppBar: true,
          appBar: AppBar(
            title: const Text(
              'Settings',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          body: Stack(
            children: <Widget>[
              const Positioned.fill(child: _Background(asset: 'images/bg.jpg')),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.only(top: kToolbarHeight),
                  child: Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 620),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: <Widget>[
                            Card(
                              shape: kSquareBorder,
                              color: kSurface,
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    const Text(
                                      'Preferred grid size',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    const Text(
                                      'Choosing a size here makes New Game '
                                      'start at that size directly. '
                                      '"Ask each time" shows a size chooser '
                                      'every time you press New Game.',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 13,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Wrap(
                                      spacing: 8,
                                      runSpacing: 8,
                                      children: <Widget>[
                                        _SizeChip(
                                          label: 'Ask each time',
                                          selected:
                                              settings.defaultGridSize == null,
                                          onTap: () {
                                            playClick();
                                            _update(settings.copyWith(
                                              defaultGridSize: null,
                                            ));
                                          },
                                        ),
                                        for (int i = GameBoard.minGridSize;
                                            i <= GameBoard.maxGridSize;
                                            i++)
                                          _SizeChip(
                                            label: '${i}x$i',
                                            selected:
                                                settings.defaultGridSize == i,
                                            onTap: () {
                                              playClick();
                                              _update(settings.copyWith(
                                                defaultGridSize: i,
                                              ));
                                            },
                                          ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            _buildToggle(
                              title: 'Show block names',
                              subtitle:
                                  'Display each block\'s name under its tile.',
                              value: settings.showBlockNames,
                              onChanged: (v) {
                                playClick();
                                _update(settings.copyWith(showBlockNames: v));
                              },
                            ),
                            const SizedBox(height: 12),
                            _buildToggle(
                              title: 'Sound effects',
                              subtitle:
                                  'Play a subtle click on interactions (where '
                                  'the OS supports it).',
                              value: settings.soundEnabled,
                              onChanged: (v) =>
                                  _update(settings.copyWith(soundEnabled: v)),
                            ),
                            const SizedBox(height: 12),
                            _buildToggle(
                              title: 'Confirm before leaving',
                              subtitle:
                                  'Ask before exiting a game and losing your '
                                  'secret and marks.',
                              value: settings.confirmLeave,
                              onChanged: (v) =>
                                  _update(settings.copyWith(confirmLeave: v)),
                            ),
                            const SizedBox(height: 12),
                            _buildToggle(
                              title: 'Confirm before resetting marks',
                              subtitle:
                                  'Ask before clearing every elimination mark.',
                              value: settings.confirmReset,
                              onChanged: (v) =>
                                  _update(settings.copyWith(confirmReset: v)),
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
      },
    );
  }

  Widget _buildToggle({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Card(
      shape: kSquareBorder,
      color: kSurface,
      child: SwitchListTile(
        shape: kSquareBorder,
        activeColor: kAccent,
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Colors.white70, fontSize: 13),
        ),
        value: value,
        onChanged: onChanged,
      ),
    );
  }
}

class _SizeChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _SizeChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? kAccent : kSurfaceAlt,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            border: Border.all(
              color: selected ? kAccent : kBorder,
              width: 1.5,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: selected ? Colors.black : Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// NEW GAME SETUP (one-game chooser — does NOT save the preference)
// ============================================================================

class NewGameSetupScreen extends StatefulWidget {
  const NewGameSetupScreen({super.key});

  @override
  State<NewGameSetupScreen> createState() => _NewGameSetupScreenState();
}

class _NewGameSetupScreenState extends State<NewGameSetupScreen> {
  late int _selectedSize;

  @override
  void initState() {
    super.initState();
    // Default the one-game chooser to the middle of the range.
    _selectedSize = 5;
  }

  void _create() {
    final int code = GameBoard.generateCode(_selectedSize);
    playClick();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => GameScreen(code: code, isHost: true),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'New Game',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Stack(
        children: <Widget>[
          const Positioned.fill(child: _Background(asset: 'images/bg.jpg')),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(top: kToolbarHeight),
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 620),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        const Text(
                          'Choose a grid size',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'This choice applies to this game only. To change '
                          'your saved preference, open Settings.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                        const SizedBox(height: 24),
                        Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 10,
                          runSpacing: 10,
                          children: <Widget>[
                            for (int i = GameBoard.minGridSize;
                                i <= GameBoard.maxGridSize;
                                i++)
                              _SizeOptionCard(
                                size: i,
                                cells: i * i,
                                selected: _selectedSize == i,
                                onTap: () {
                                  playClick();
                                  setState(() => _selectedSize = i);
                                },
                              ),
                          ],
                        ),
                        const SizedBox(height: 32),
                        FilledButton.icon(
                          onPressed: _create,
                          style: FilledButton.styleFrom(
                            backgroundColor: kAccent,
                            foregroundColor: Colors.black,
                            shape: kSquareBorder,
                            padding: const EdgeInsets.symmetric(vertical: 18),
                          ),
                          icon: const Icon(Icons.rocket_launch_rounded),
                          label: const Text(
                            'Create Game',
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
        ],
      ),
    );
  }
}

class _SizeOptionCard extends StatelessWidget {
  final int size;
  final int cells;
  final bool selected;
  final VoidCallback onTap;

  const _SizeOptionCard({
    required this.size,
    required this.cells,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? kAccentSoft : kSurface,
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: 130,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          decoration: BoxDecoration(
            border: Border.all(
              color: selected ? kAccent : kBorder,
              width: selected ? 2 : 1.5,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                '${size}x$size',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: selected ? kAccent : Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '$cells blocks',
                style: const TextStyle(color: Colors.white60, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// JOIN GAME
// ============================================================================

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
    final text = _controller.text.trim();

    if (text.isEmpty) {
      setState(() => _error = 'Please enter a game code.');
      return;
    }
    if (text.length != 7 && text.length != 8) {
      setState(() => _error =
          'Codes are 7 digits (sizes 2-9) or 8 digits (size 10).');
      return;
    }
    final code = GameBoard.tryParseCode(text);
    if (code == null) {
      setState(() => _error =
          'That code is not valid. Check the digits and try again.');
      return;
    }

    setState(() => _error = null);
    playClick();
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
      appBar: AppBar(
        title: const Text(
          'Join Game',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Stack(
        children: <Widget>[
          const Positioned.fill(
            child: _Background(asset: 'images/guesstheblockicon.png'),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(top: kToolbarHeight),
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 460),
                    child: Card(
                      color: kSurface,
                      shape: kSquareBorder,
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: <Widget>[
                            const Icon(
                              Icons.login_rounded,
                              size: 40,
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
                              'Ask your friend for the code on their game '
                              'screen. The leading digit(s) tell the app '
                              'which grid size to use.',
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
                                LengthLimitingTextInputFormatter(8),
                              ],
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 24,
                                letterSpacing: 6,
                                fontWeight: FontWeight.bold,
                              ),
                              decoration: InputDecoration(
                                hintText: '5000000',
                                errorText: _error,
                                errorMaxLines: 3,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 18,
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
                                shape: kSquareBorder,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16),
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

// ============================================================================
// GAME
// ============================================================================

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

    final board = GameBoard.fromCode(widget.code);
    if (!mounted) return;

    if (board == null) {
      setState(() {
        _phase = GamePhase.error;
        _errorMessage =
            'Could not build a board for code ${widget.code}. Either the code '
            'is invalid or the project does not contain enough unique block '
            'images: a 10x10 grid needs 100 distinct image paths.';
      });
      return;
    }

    setState(() {
      _board = board;
      _phase = GamePhase.selectingSecret;
    });
  }

  Future<void> _copyCode() async {
    final board = _board;
    if (board == null) return;
    try {
      await Clipboard.setData(ClipboardData(text: '${board.code}'));
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Game code copied to clipboard'),
          duration: Duration(seconds: 2),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not copy to clipboard'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  void _onTileTap(int index) {
    playClick();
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

  Future<void> _resetMarks() async {
    if (_eliminated.isEmpty) return;
    playClick();
    if (settingsNotifier.value.confirmReset) {
      final ok = await showAppDialog<bool>(
        context: context,
        title: const Text('Reset all marks?'),
        content: const Text(
          'This clears every elimination mark on your board. Your secret '
          'block is not affected.',
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: kAccent,
              foregroundColor: Colors.black,
              shape: kSquareBorder,
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Reset'),
          ),
        ],
      );
      if (ok != true || !mounted) return;
    }
    setState(_eliminated.clear);
  }

  Future<void> _confirmSecret() async {
    final index = _draftSecret;
    final board = _board;
    if (index == null || board == null) return;

    final ok = await showAppDialog<bool>(
      context: context,
      title: const Text('Lock in your secret block?'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SizedBox(
            width: 110,
            height: 110,
            child: DecoratedBox(
              decoration: BoxDecoration(
                border: Border.all(color: kAccent, width: 2),
              ),
              child: _BlockImage(path: board.blocks[index]),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            blockName(board.blocks[index]),
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 8),
          const Text(
            'You cannot change your secret block after confirming.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Back'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: kAccent,
            foregroundColor: Colors.black,
            shape: kSquareBorder,
          ),
          onPressed: () => Navigator.of(context).pop(true),
          child: const Text('Confirm'),
        ),
      ],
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
    if (!settingsNotifier.value.confirmLeave) return true;
    final leave = await showAppDialog<bool>(
      context: context,
      title: const Text('Leave game?'),
      content: const Text(
        'Your secret block and elimination marks will be lost. You can rejoin '
        'later with the same code to get the identical board.',
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Stay'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: kDanger,
            foregroundColor: Colors.white,
            shape: kSquareBorder,
          ),
          onPressed: () => Navigator.of(context).pop(true),
          child: const Text('Leave'),
        ),
      ],
    );
    return leave ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final leave = await _confirmLeave();
        if (leave && mounted) Navigator.of(context).pop();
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
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SizedBox(
            width: 44,
            height: 44,
            child: CircularProgressIndicator(color: kAccent, strokeWidth: 3),
          ),
          SizedBox(height: 14),
          Text(
            'Preparing board...',
            style: TextStyle(color: Colors.white70, fontSize: 14),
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
              const SizedBox(height: 14),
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
              const SizedBox(height: 22),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(shape: kSquareBorder),
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Back'),
                  ),
                  const SizedBox(width: 12),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: kAccent,
                      foregroundColor: Colors.black,
                      shape: kSquareBorder,
                    ),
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
    final board = _board!;
    final selecting = _phase == GamePhase.selectingSecret;
    final showNames = settingsNotifier.value.showBlockNames;

    return Column(
      children: <Widget>[
        _buildCodeBanner(board),
        if (selecting) _buildSelectionBanner(),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: _buildGridArea(board, showNames, selecting),
          ),
        ),
        _buildControls(selecting),
      ],
    );
  }

  Widget _buildGridArea(GameBoard board, bool showNames, bool selecting) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const double innerPadding = 10.0;
        const double minTile = 32.0;
        const double maxTile = 110.0;

        final int size = board.gridSize;
        final double spacing =
            size <= 4 ? 8.0 : (size <= 6 ? 6.0 : (size <= 8 ? 5.0 : 4.0));

        final double maxSide =
            constraints.maxWidth < constraints.maxHeight
                ? constraints.maxWidth
                : constraints.maxHeight;

        double computed = (maxSide - innerPadding * 2 - spacing * (size - 1)) / size;
        bool needsScroll = false;
        if (computed < minTile) {
          computed = minTile;
          needsScroll = true;
        }
        if (computed > maxTile) computed = maxTile;

        final double gridContent = computed * size + spacing * (size - 1);
        final double gridOuter = gridContent + innerPadding * 2;

        final gridWidget = SizedBox(
          width: gridOuter,
          height: gridOuter,
          child: Container(
            padding: const EdgeInsets.all(innerPadding),
            decoration: BoxDecoration(
              color: const Color(0x66000000),
              border: Border.all(color: kBorder, width: 1.5),
            ),
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: size,
                mainAxisSpacing: spacing,
                crossAxisSpacing: spacing,
              ),
              itemCount: board.blocks.length,
              itemBuilder: (context, index) {
                return _BlockTile(
                  imagePath: board.blocks[index],
                  eliminated: _eliminated.contains(index),
                  isSecret: _secretIndex == index,
                  isDraft: selecting && _draftSecret == index,
                  showName: showNames,
                  onTap: () => _onTileTap(index),
                );
              },
            ),
          ),
        );

        if (needsScroll) {
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SingleChildScrollView(
              child: gridWidget,
            ),
          );
        }
        return Center(child: gridWidget);
      },
    );
  }

  Widget _buildCodeBanner(GameBoard board) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 6, 12, 4),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: kSurface,
                border: Border.all(color: kBorder),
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
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Text(
                      '${board.code}',
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                        color: kAccent,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: kAccentSoft,
                      border: Border.all(color: kAccentBorder),
                    ),
                    child: Text(
                      '${board.gridSize}x${board.gridSize}',
                      style: const TextStyle(
                        color: kAccent,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 6),
          IconButton(
            tooltip: 'Copy code',
            onPressed: _copyCode,
            icon: const Icon(Icons.copy_rounded),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectionBanner() {
    final hasDraft = _draftSecret != null;
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 4, 12, 4),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: kAccentSoft,
        border: Border.all(color: kAccentBorder),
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
              style: const TextStyle(fontSize: 12.5),
            ),
          ),
          if (hasDraft) ...<Widget>[
            const SizedBox(width: 8),
            FilledButton(
              onPressed: _confirmSecret,
              style: FilledButton.styleFrom(
                backgroundColor: kAccent,
                foregroundColor: Colors.black,
                shape: kSquareBorder,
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
    final playing = _phase == GamePhase.playing;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 10),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Wrap(
              spacing: 12,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: <Widget>[
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(shape: kSquareBorder),
                  onPressed:
                      playing && _eliminated.isNotEmpty ? _resetMarks : null,
                  icon: const Icon(Icons.restart_alt_rounded, size: 18),
                  label: const Text('Reset marks'),
                ),
                if (playing)
                  Text(
                    '${_eliminated.length} / ${_board!.cellCount} eliminated',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                if (selecting)
                  const Text(
                    'Selecting secret...',
                    style: TextStyle(color: kAccent, fontSize: 12),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          FilledButton.tonalIcon(
            style: FilledButton.styleFrom(shape: kSquareBorder),
            onPressed: () async {
              final leave = await _confirmLeave();
              if (leave && mounted) Navigator.of(context).pop();
            },
            icon: const Icon(Icons.logout_rounded, size: 18),
            label: const Text('Exit'),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// TILE
// ============================================================================

class _BlockTile extends StatefulWidget {
  final String imagePath;
  final bool eliminated;
  final bool isSecret;
  final bool isDraft;
  final bool showName;
  final VoidCallback onTap;

  const _BlockTile({
    required this.imagePath,
    required this.eliminated,
    required this.isSecret,
    required this.isDraft,
    required this.showName,
    required this.onTap,
  });

  @override
  State<_BlockTile> createState() => _BlockTileState();
}

class _BlockTileState extends State<_BlockTile> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final tileSide = constraints.maxWidth;
        final nameFont = (tileSide / 8.5).clamp(6.0, 12.0).toDouble();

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
          borderColor = kBorder;
          borderWidth = 1.5;
        }

        final semanticParts = <String>[
          blockName(widget.imagePath),
          widget.eliminated ? 'eliminated' : 'available',
          if (widget.isSecret) 'your secret block',
          if (widget.isDraft) 'selected candidate',
        ];

        return Semantics(
          button: true,
          label: semanticParts.join(', '),
          child: MouseRegion(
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
                    border: Border.all(color: borderColor, width: borderWidth),
                  ),
                  clipBehavior: Clip.hardEdge,
                  child: Stack(
                    fit: StackFit.expand,
                    children: <Widget>[
                      _BlockImage(path: widget.imagePath),
                      if (widget.eliminated)
                        const ColoredBox(color: Color(0xB8000000)),
                      if (widget.eliminated)
                        const Center(
                          child: Icon(Icons.close_rounded,
                              color: kDanger, size: 26),
                        ),
                      if (widget.isSecret || widget.isDraft)
                        Positioned(
                          top: 3,
                          right: 3,
                          child: Container(
                            padding: const EdgeInsets.all(3),
                            color: widget.isSecret ? kGold : kAccent,
                            child: Icon(
                              widget.isSecret
                                  ? Icons.star_rounded
                                  : Icons.check_rounded,
                              size: 12,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      if (widget.showName)
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: Container(
                            color: Colors.black.withAlpha(180),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 2, vertical: 1),
                            child: Text(
                              blockName(widget.imagePath),
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: nameFont,
                                color: Colors.white,
                                height: 1.1,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}