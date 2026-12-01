-- Who has been playing, written by tools\UpdateActivity.ps1. Do not edit by hand.
--
-- Built from the activity log the ladder pass keeps, which records a row each
-- time a character's win or loss count moves between two polls. It costs no
-- requests: every figure here was already paid for by that pass.
--
-- Keyed by the display name exactly as the leaderboard carries it, joined to
-- the log on the generator's side. Do NOT lowercase a name to look it up:
-- Lua's :lower() folds only A-Z and would miss every accented character.
--
-- [hours][bracket]["Name|realm"] = { won, lost, rating moved, minutes ago }
--
-- "Minutes ago" counts back from `built` below, not from now, and it is when
-- the character was last SEEN to have played rather than when they played.
-- The ladder is polled on a timer, so a game is noticed at the next poll --
-- accurate to fifteen minutes on Mists and to the hour on Anniversary.
ArenaPlusData = ArenaPlusData or {}
local ns = ArenaPlusData

ns.ACTIVITY_BY_REGION = ns.ACTIVITY_BY_REGION or {}

ns.ACTIVITY_BY_REGION["eu"] = {
	built = 1796148030,
	builtText = "2026-12-01 01:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 5, 3, -50, 48 },
			["Aquohard|shekzeer"] = { 1, 5, 6, 48 },
			["Hanteryaga|shekzeer"] = { 1, 5, 6, 48 },
			["Ithildrin|mirage-raceway"] = { 4, 1, 57, 48 },
			["Mbäppé|auberdine"] = { 4, 1, 67, 48 },
			["Orestis|norushen"] = { 0, 1, -2, 47 },
		},
		[2] = {
			["Holylax|garalon"] = { 8, 1, 30, 48 },
			["Гаррош|flamegor"] = { 8, 1, 36, 48 },
			["Gnomitta|hoptallus"] = { 0, 8, 0, 30 },
			["Screwella|firemaw"] = { 0, 8, 0, 48 },
			["Lazinka|norushen"] = { 6, 1, 23, 48 },
			["Skorpiys|norushen"] = { 2, 0, 8, 48 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 5, 3, -50, 48 },
			["Aquohard|shekzeer"] = { 1, 5, 6, 48 },
			["Hanteryaga|shekzeer"] = { 1, 5, 6, 48 },
			["Ithildrin|mirage-raceway"] = { 4, 1, 57, 48 },
			["Mbäppé|auberdine"] = { 4, 1, 67, 48 },
			["Orestis|norushen"] = { 0, 1, -2, 47 },
		},
		[2] = {
			["Holylax|garalon"] = { 8, 1, 30, 48 },
			["Гаррош|flamegor"] = { 8, 1, 36, 48 },
			["Gnomitta|hoptallus"] = { 0, 8, 0, 30 },
			["Screwella|firemaw"] = { 0, 8, 0, 48 },
			["Lazinka|norushen"] = { 6, 1, 23, 48 },
			["Skorpiys|norushen"] = { 2, 0, 8, 48 },
			["Derxibro|shekzeer"] = { 1, 0, 4, 75 },
			["Savexx|shekzeer"] = { 1, 0, 4, 66 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 75 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 5, 3, -50, 48 },
			["Aquohard|shekzeer"] = { 1, 5, 6, 48 },
			["Hanteryaga|shekzeer"] = { 1, 5, 6, 48 },
			["Ithildrin|mirage-raceway"] = { 4, 1, 57, 48 },
			["Mbäppé|auberdine"] = { 4, 1, 67, 48 },
			["Bakomba|shekzeer"] = { 2, 0, 4, 217 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 196 },
			["Flárín|shekzeer"] = { 2, 0, 4, 215 },
			["Kream|shekzeer"] = { 0, 2, -2, 197 },
			["Orestis|norushen"] = { 0, 1, -2, 47 },
		},
		[2] = {
			["Holylax|garalon"] = { 8, 1, 30, 48 },
			["Гаррош|flamegor"] = { 8, 1, 36, 48 },
			["Gnomitta|hoptallus"] = { 0, 8, 0, 30 },
			["Screwella|firemaw"] = { 0, 8, 0, 48 },
			["Lazinka|norushen"] = { 6, 1, 23, 48 },
			["Skorpiys|norushen"] = { 2, 0, 8, 48 },
			["Derxibro|shekzeer"] = { 1, 0, 4, 75 },
			["Savexx|shekzeer"] = { 1, 0, 4, 66 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 75 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 5, 3, -50, 48 },
			["Aquohard|shekzeer"] = { 1, 5, 6, 48 },
			["Hanteryaga|shekzeer"] = { 1, 5, 6, 48 },
			["Ithildrin|mirage-raceway"] = { 4, 1, 57, 48 },
			["Mbäppé|auberdine"] = { 4, 1, 67, 48 },
			["Bakomba|shekzeer"] = { 2, 0, 4, 217 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 196 },
			["Flárín|shekzeer"] = { 2, 0, 4, 215 },
			["Kream|shekzeer"] = { 0, 2, -2, 197 },
			["Orestis|norushen"] = { 0, 1, -2, 47 },
		},
		[2] = {
			["Holylax|garalon"] = { 8, 1, 30, 48 },
			["Гаррош|flamegor"] = { 8, 1, 36, 48 },
			["Gnomitta|hoptallus"] = { 0, 8, 0, 30 },
			["Screwella|firemaw"] = { 0, 8, 0, 48 },
			["Lazinka|norushen"] = { 6, 1, 23, 48 },
			["Skorpiys|norushen"] = { 2, 0, 8, 48 },
			["Derxibro|shekzeer"] = { 1, 0, 4, 75 },
			["Savexx|shekzeer"] = { 1, 0, 4, 66 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 75 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Aquohard|shekzeer"] = { 17, 26, 303, 48 },
			["Hanteryaga|shekzeer"] = { 17, 26, 303, 48 },
			["Frannkytv|shekzeer"] = { 19, 15, 93, 1092 },
			["Savexx|shekzeer"] = { 19, 15, -6, 1039 },
			["Mbäppé|auberdine"] = { 15, 9, 278, 48 },
			["Marlk|shekzeer"] = { 10, 11, 44, 1182 },
			["Ayvara|shekzeer"] = { 7, 9, -5, 1211 },
			["Gitrdone|shekzeer"] = { 9, 7, 11, 1207 },
			["Mythrugun|shekzeer"] = { 7, 9, -5, 1200 },
			["Rainbowrïder|shekzeer"] = { 9, 7, 11, 1208 },
			["Ryuuman|shekzeer"] = { 8, 8, 115, 1128 },
			["Vrct|shekzeer"] = { 16, 0, 31, 1116 },
			["Grumpyolbaby|shekzeer"] = { 4, 11, -22, 948 },
			["Hopedieslast|shekzeer"] = { 4, 11, -4, 948 },
			["Bàdcát|auberdine"] = { 3, 11, -31, 1178 },
			["Bobbysta|auberdine"] = { 3, 11, -40, 1178 },
			["Yezze|garalon"] = { 10, 3, 72, 1343 },
			["Холлигерл|flamegor"] = { 10, 3, 66, 1341 },
			["Talbyfirst|shekzeer"] = { 7, 5, 57, 1046 },
			["Heallnah|shekzeer"] = { 5, 5, -8, 1345 },
			["Ineo|shekzeer"] = { 3, 7, 40, 1330 },
			["Triplecheese|shekzeer"] = { 3, 6, 2, 1253 },
			["Cherryontop|shekzeer"] = { 6, 2, 101, 1308 },
			["Keyoo|shekzeer"] = { 6, 2, 24, 1412 },
			["Madaurmada|shekzeer"] = { 5, 3, -50, 48 },
			["Knouckouds|auberdine"] = { 5, 2, 26, 1208 },
			["Woodsboro|auberdine"] = { 5, 2, 26, 1208 },
			["Crazyskill|shekzeer"] = { 2, 4, -33, 1308 },
			["Kream|shekzeer"] = { 1, 5, -6, 197 },
			["Madaurpapa|shekzeer"] = { 6, 0, 27, 1308 },
			["Mythrugu|shekzeer"] = { 2, 4, -22, 1361 },
			["Satåna|garalon"] = { 6, 0, 29, 1049 },
			["Satånaz|shekzeer"] = { 6, 0, 6, 1116 },
			["Vrctx|shekzeer"] = { 6, 0, 29, 1049 },
			["Abdiwallahi|shekzeer"] = { 2, 3, 30, 1128 },
			["Angrywife|shekzeer"] = { 2, 3, -10, 1397 },
			["Dogfight|shekzeer"] = { 1, 4, -44, 1128 },
			["Doublecheese|shekzeer"] = { 3, 2, 8, 1344 },
			["Ithildrin|mirage-raceway"] = { 4, 1, 57, 48 },
			["Marlkx|shekzeer"] = { 1, 4, -18, 1355 },
			["Srtdrippa|everlook"] = { 1, 4, -18, 1355 },
			["Thepríest|mirage-raceway"] = { 1, 4, -35, 1272 },
			["Enjoybro|shekzeer"] = { 1, 3, -27, 1326 },
			["Kakalocko|shekzeer"] = { 1, 3, -1, 1256 },
			["Wheelkick|shekzeer"] = { 4, 0, 21, 1325 },
			["Cuckmycoocon|shekzeer"] = { 1, 2, -3, 1292 },
			["Derxi|shekzeer"] = { 2, 1, 9, 1333 },
			["Domnox|auberdine"] = { 0, 3, -10, 1100 },
			["Idontflinch|garalon"] = { 2, 1, 5, 1308 },
			["Nightstream|hoptallus"] = { 1, 2, 6, 1128 },
			["Tchaktchac|auberdine"] = { 0, 3, -10, 1100 },
			["Triplepizza|shekzeer"] = { 1, 2, -8, 1128 },
			["Angrycubanx|shekzeer"] = { 1, 1, 2, 1072 },
			["Bakomba|shekzeer"] = { 2, 0, 4, 217 },
			["Btix|shekzeer"] = { 1, 1, 19, 1169 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 196 },
			["Flárín|shekzeer"] = { 2, 0, 4, 215 },
			["Lilfeather|shekzeer"] = { 1, 1, -8, 1128 },
			["Qwanya|shekzeer"] = { 1, 1, 14, 1070 },
			["ßlinkd|shekzeer"] = { 0, 2, -13, 1352 },
			["ßonnießlue|shekzeer"] = { 0, 2, -32, 1334 },
			["Taillung|shekzeer"] = { 2, 0, 8, 1366 },
			["Coldcofeesux|shekzeer"] = { 0, 1, -5, 1128 },
			["Orestis|norushen"] = { 0, 1, -2, 47 },
		},
		[2] = {
			["Гаррош|flamegor"] = { 8, 2, 36, 48 },
			["Holylax|garalon"] = { 8, 1, 30, 48 },
			["Gnomitta|hoptallus"] = { 0, 8, 0, 30 },
			["Screwella|firemaw"] = { 0, 8, 0, 48 },
			["Lazinka|norushen"] = { 6, 1, 23, 48 },
			["Skorpiys|norushen"] = { 2, 0, 8, 48 },
			["Derxibro|shekzeer"] = { 1, 0, 4, 75 },
			["Savexx|shekzeer"] = { 1, 0, 4, 66 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 75 },
		},
	},
}

