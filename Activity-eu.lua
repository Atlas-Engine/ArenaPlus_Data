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
	built = 1796151625,
	builtText = "2026-12-01 02:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Makkezi|shekzeer"] = { 1, 6, -13, 23 },
			["Ziggemaster|shekzeer"] = { 1, 6, -11, 23 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 5, 3, -50, 107 },
			["Makkezi|shekzeer"] = { 1, 6, -13, 23 },
			["Ziggemaster|shekzeer"] = { 1, 6, -11, 23 },
			["Aquohard|shekzeer"] = { 1, 5, 6, 107 },
			["Hanteryaga|shekzeer"] = { 1, 5, 6, 107 },
			["Ithildrin|mirage-raceway"] = { 4, 1, 57, 107 },
			["Mbäppé|auberdine"] = { 4, 1, 67, 107 },
			["Orestis|norushen"] = { 0, 1, -2, 107 },
		},
		[2] = {
			["Holylax|garalon"] = { 8, 1, 30, 107 },
			["Гаррош|flamegor"] = { 8, 1, 36, 107 },
			["Gnomitta|hoptallus"] = { 0, 8, 0, 90 },
			["Screwella|firemaw"] = { 0, 8, 0, 107 },
			["Lazinka|norushen"] = { 6, 1, 23, 107 },
			["Skorpiys|norushen"] = { 2, 0, 8, 107 },
			["Derxibro|shekzeer"] = { 1, 0, 4, 135 },
			["Savexx|shekzeer"] = { 1, 0, 4, 126 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 135 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 5, 3, -50, 107 },
			["Makkezi|shekzeer"] = { 1, 6, -13, 23 },
			["Ziggemaster|shekzeer"] = { 1, 6, -11, 23 },
			["Aquohard|shekzeer"] = { 1, 5, 6, 107 },
			["Hanteryaga|shekzeer"] = { 1, 5, 6, 107 },
			["Ithildrin|mirage-raceway"] = { 4, 1, 57, 107 },
			["Mbäppé|auberdine"] = { 4, 1, 67, 107 },
			["Bakomba|shekzeer"] = { 2, 0, 4, 276 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 256 },
			["Flárín|shekzeer"] = { 2, 0, 4, 275 },
			["Kream|shekzeer"] = { 0, 2, -2, 257 },
			["Orestis|norushen"] = { 0, 1, -2, 107 },
		},
		[2] = {
			["Holylax|garalon"] = { 8, 1, 30, 107 },
			["Гаррош|flamegor"] = { 8, 1, 36, 107 },
			["Gnomitta|hoptallus"] = { 0, 8, 0, 90 },
			["Screwella|firemaw"] = { 0, 8, 0, 107 },
			["Lazinka|norushen"] = { 6, 1, 23, 107 },
			["Skorpiys|norushen"] = { 2, 0, 8, 107 },
			["Derxibro|shekzeer"] = { 1, 0, 4, 135 },
			["Savexx|shekzeer"] = { 1, 0, 4, 126 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 135 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 5, 3, -50, 107 },
			["Makkezi|shekzeer"] = { 1, 6, -13, 23 },
			["Ziggemaster|shekzeer"] = { 1, 6, -11, 23 },
			["Aquohard|shekzeer"] = { 1, 5, 6, 107 },
			["Hanteryaga|shekzeer"] = { 1, 5, 6, 107 },
			["Ithildrin|mirage-raceway"] = { 4, 1, 57, 107 },
			["Mbäppé|auberdine"] = { 4, 1, 67, 107 },
			["Bakomba|shekzeer"] = { 2, 0, 4, 276 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 256 },
			["Flárín|shekzeer"] = { 2, 0, 4, 275 },
			["Kream|shekzeer"] = { 0, 2, -2, 257 },
			["Orestis|norushen"] = { 0, 1, -2, 107 },
		},
		[2] = {
			["Holylax|garalon"] = { 8, 1, 30, 107 },
			["Гаррош|flamegor"] = { 8, 1, 36, 107 },
			["Gnomitta|hoptallus"] = { 0, 8, 0, 90 },
			["Screwella|firemaw"] = { 0, 8, 0, 107 },
			["Lazinka|norushen"] = { 6, 1, 23, 107 },
			["Skorpiys|norushen"] = { 2, 0, 8, 107 },
			["Derxibro|shekzeer"] = { 1, 0, 4, 135 },
			["Savexx|shekzeer"] = { 1, 0, 4, 126 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 135 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Aquohard|shekzeer"] = { 17, 26, 303, 107 },
			["Hanteryaga|shekzeer"] = { 17, 26, 303, 107 },
			["Frannkytv|shekzeer"] = { 19, 15, 93, 1152 },
			["Savexx|shekzeer"] = { 19, 15, -6, 1099 },
			["Mbäppé|auberdine"] = { 15, 9, 278, 107 },
			["Marlk|shekzeer"] = { 10, 11, 44, 1242 },
			["Ayvara|shekzeer"] = { 7, 9, -5, 1271 },
			["Gitrdone|shekzeer"] = { 9, 7, 11, 1267 },
			["Mythrugun|shekzeer"] = { 7, 9, -5, 1260 },
			["Rainbowrïder|shekzeer"] = { 9, 7, 11, 1268 },
			["Ryuuman|shekzeer"] = { 8, 8, 115, 1187 },
			["Vrct|shekzeer"] = { 16, 0, 31, 1176 },
			["Grumpyolbaby|shekzeer"] = { 4, 11, -22, 1007 },
			["Hopedieslast|shekzeer"] = { 4, 11, -4, 1007 },
			["Bàdcát|auberdine"] = { 3, 11, -31, 1238 },
			["Bobbysta|auberdine"] = { 3, 11, -40, 1238 },
			["Yezze|garalon"] = { 10, 3, 72, 1402 },
			["Холлигерл|flamegor"] = { 10, 3, 66, 1401 },
			["Talbyfirst|shekzeer"] = { 7, 5, 57, 1106 },
			["Heallnah|shekzeer"] = { 5, 5, -8, 1405 },
			["Ineo|shekzeer"] = { 3, 7, 40, 1390 },
			["Triplecheese|shekzeer"] = { 3, 6, 2, 1313 },
			["Cherryontop|shekzeer"] = { 6, 2, 101, 1367 },
			["Madaurmada|shekzeer"] = { 5, 3, -50, 107 },
			["Knouckouds|auberdine"] = { 5, 2, 26, 1268 },
			["Makkezi|shekzeer"] = { 1, 6, -13, 23 },
			["Woodsboro|auberdine"] = { 5, 2, 26, 1268 },
			["Ziggemaster|shekzeer"] = { 1, 6, -11, 23 },
			["Crazyskill|shekzeer"] = { 2, 4, -33, 1367 },
			["Madaurpapa|shekzeer"] = { 6, 0, 27, 1367 },
			["Mythrugu|shekzeer"] = { 2, 4, -22, 1421 },
			["Satåna|garalon"] = { 6, 0, 29, 1109 },
			["Satånaz|shekzeer"] = { 6, 0, 6, 1176 },
			["Vrctx|shekzeer"] = { 6, 0, 29, 1109 },
			["Abdiwallahi|shekzeer"] = { 2, 3, 30, 1187 },
			["Dogfight|shekzeer"] = { 1, 4, -44, 1187 },
			["Doublecheese|shekzeer"] = { 3, 2, 8, 1404 },
			["Ithildrin|mirage-raceway"] = { 4, 1, 57, 107 },
			["Kream|shekzeer"] = { 1, 4, 5, 257 },
			["Marlkx|shekzeer"] = { 1, 4, -18, 1415 },
			["Srtdrippa|everlook"] = { 1, 4, -18, 1415 },
			["Thepríest|mirage-raceway"] = { 1, 4, -35, 1331 },
			["Enjoybro|shekzeer"] = { 1, 3, -27, 1386 },
			["Kakalocko|shekzeer"] = { 1, 3, -1, 1316 },
			["Wheelkick|shekzeer"] = { 4, 0, 21, 1384 },
			["Cuckmycoocon|shekzeer"] = { 1, 2, -3, 1352 },
			["Derxi|shekzeer"] = { 2, 1, 9, 1393 },
			["Domnox|auberdine"] = { 0, 3, -10, 1160 },
			["Idontflinch|garalon"] = { 2, 1, 5, 1367 },
			["Nightstream|hoptallus"] = { 1, 2, 6, 1187 },
			["Tchaktchac|auberdine"] = { 0, 3, -10, 1160 },
			["Triplepizza|shekzeer"] = { 1, 2, -8, 1187 },
			["Angrycubanx|shekzeer"] = { 1, 1, 2, 1132 },
			["Bakomba|shekzeer"] = { 2, 0, 4, 276 },
			["Btix|shekzeer"] = { 1, 1, 19, 1229 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 256 },
			["Flárín|shekzeer"] = { 2, 0, 4, 275 },
			["Lilfeather|shekzeer"] = { 1, 1, -8, 1187 },
			["Qwanya|shekzeer"] = { 1, 1, 14, 1130 },
			["ßlinkd|shekzeer"] = { 0, 2, -13, 1412 },
			["ßonnießlue|shekzeer"] = { 0, 2, -32, 1394 },
			["Taillung|shekzeer"] = { 2, 0, 8, 1426 },
			["Coldcofeesux|shekzeer"] = { 0, 1, -5, 1187 },
			["Orestis|norushen"] = { 0, 1, -2, 107 },
		},
		[2] = {
			["Гаррош|flamegor"] = { 8, 2, 36, 107 },
			["Holylax|garalon"] = { 8, 1, 30, 107 },
			["Gnomitta|hoptallus"] = { 0, 8, 0, 90 },
			["Screwella|firemaw"] = { 0, 8, 0, 107 },
			["Lazinka|norushen"] = { 6, 1, 23, 107 },
			["Skorpiys|norushen"] = { 2, 0, 8, 107 },
			["Derxibro|shekzeer"] = { 1, 0, 4, 135 },
			["Savexx|shekzeer"] = { 1, 0, 4, 126 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 135 },
		},
	},
}

