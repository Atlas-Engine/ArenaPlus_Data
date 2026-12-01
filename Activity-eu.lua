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
	built = 1796155236,
	builtText = "2026-12-01 03:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Aquohard|shekzeer"] = { 7, 11, 33, 28 },
			["Mbäppé|auberdine"] = { 9, 7, 80, 23 },
			["Tastemydmg|shekzeer"] = { 6, 6, 17, 56 },
			["Tyralíon|shekzeer"] = { 6, 6, 17, 56 },
			["Btix|shekzeer"] = { 1, 3, 21, 5 },
			["Heallnah|shekzeer"] = { 0, 4, -33, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Aquohard|shekzeer"] = { 8, 16, 39, 28 },
			["Mbäppé|auberdine"] = { 13, 8, 147, 23 },
			["Tastemydmg|shekzeer"] = { 6, 6, 17, 56 },
			["Tyralíon|shekzeer"] = { 6, 6, 17, 56 },
			["Madaurmada|shekzeer"] = { 5, 3, -50, 168 },
			["Makkezi|shekzeer"] = { 1, 6, -13, 83 },
			["Ziggemaster|shekzeer"] = { 1, 6, -11, 83 },
			["Hanteryaga|shekzeer"] = { 1, 5, 6, 168 },
			["Ithildrin|mirage-raceway"] = { 4, 1, 57, 168 },
			["Btix|shekzeer"] = { 1, 3, 21, 5 },
			["Heallnah|shekzeer"] = { 0, 4, -33, 46 },
			["Orestis|norushen"] = { 0, 1, -2, 167 },
		},
		[2] = {
			["Holylax|garalon"] = { 8, 1, 30, 168 },
			["Гаррош|flamegor"] = { 8, 1, 36, 168 },
			["Gnomitta|hoptallus"] = { 0, 8, 0, 150 },
			["Screwella|firemaw"] = { 0, 8, 0, 168 },
			["Lazinka|norushen"] = { 6, 1, 23, 168 },
			["Skorpiys|norushen"] = { 2, 0, 8, 168 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Aquohard|shekzeer"] = { 8, 16, 39, 28 },
			["Mbäppé|auberdine"] = { 13, 8, 147, 23 },
			["Tastemydmg|shekzeer"] = { 6, 6, 17, 56 },
			["Tyralíon|shekzeer"] = { 6, 6, 17, 56 },
			["Madaurmada|shekzeer"] = { 5, 3, -50, 168 },
			["Makkezi|shekzeer"] = { 1, 6, -13, 83 },
			["Ziggemaster|shekzeer"] = { 1, 6, -11, 83 },
			["Hanteryaga|shekzeer"] = { 1, 5, 6, 168 },
			["Ithildrin|mirage-raceway"] = { 4, 1, 57, 168 },
			["Btix|shekzeer"] = { 1, 3, 21, 5 },
			["Heallnah|shekzeer"] = { 0, 4, -33, 46 },
			["Bakomba|shekzeer"] = { 2, 0, 4, 337 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 316 },
			["Flárín|shekzeer"] = { 2, 0, 4, 335 },
			["Kream|shekzeer"] = { 0, 2, -2, 317 },
			["Orestis|norushen"] = { 0, 1, -2, 167 },
		},
		[2] = {
			["Holylax|garalon"] = { 8, 1, 30, 168 },
			["Гаррош|flamegor"] = { 8, 1, 36, 168 },
			["Gnomitta|hoptallus"] = { 0, 8, 0, 150 },
			["Screwella|firemaw"] = { 0, 8, 0, 168 },
			["Lazinka|norushen"] = { 6, 1, 23, 168 },
			["Skorpiys|norushen"] = { 2, 0, 8, 168 },
			["Derxibro|shekzeer"] = { 1, 0, 4, 195 },
			["Savexx|shekzeer"] = { 1, 0, 4, 186 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 195 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Aquohard|shekzeer"] = { 8, 16, 39, 28 },
			["Mbäppé|auberdine"] = { 13, 8, 147, 23 },
			["Tastemydmg|shekzeer"] = { 6, 6, 17, 56 },
			["Tyralíon|shekzeer"] = { 6, 6, 17, 56 },
			["Madaurmada|shekzeer"] = { 5, 3, -50, 168 },
			["Makkezi|shekzeer"] = { 1, 6, -13, 83 },
			["Ziggemaster|shekzeer"] = { 1, 6, -11, 83 },
			["Hanteryaga|shekzeer"] = { 1, 5, 6, 168 },
			["Ithildrin|mirage-raceway"] = { 4, 1, 57, 168 },
			["Btix|shekzeer"] = { 1, 3, 21, 5 },
			["Heallnah|shekzeer"] = { 0, 4, -33, 46 },
			["Bakomba|shekzeer"] = { 2, 0, 4, 337 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 316 },
			["Flárín|shekzeer"] = { 2, 0, 4, 335 },
			["Kream|shekzeer"] = { 0, 2, -2, 317 },
			["Orestis|norushen"] = { 0, 1, -2, 167 },
		},
		[2] = {
			["Holylax|garalon"] = { 8, 1, 30, 168 },
			["Гаррош|flamegor"] = { 8, 1, 36, 168 },
			["Gnomitta|hoptallus"] = { 0, 8, 0, 150 },
			["Screwella|firemaw"] = { 0, 8, 0, 168 },
			["Lazinka|norushen"] = { 6, 1, 23, 168 },
			["Skorpiys|norushen"] = { 2, 0, 8, 168 },
			["Derxibro|shekzeer"] = { 1, 0, 4, 195 },
			["Savexx|shekzeer"] = { 1, 0, 4, 186 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 195 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Aquohard|shekzeer"] = { 24, 37, 336, 28 },
			["Hanteryaga|shekzeer"] = { 17, 26, 303, 168 },
			["Mbäppé|auberdine"] = { 24, 16, 358, 23 },
			["Frannkytv|shekzeer"] = { 19, 15, 93, 1212 },
			["Savexx|shekzeer"] = { 19, 15, -6, 1160 },
			["Marlk|shekzeer"] = { 10, 11, 44, 1302 },
			["Ayvara|shekzeer"] = { 7, 9, -5, 1331 },
			["Gitrdone|shekzeer"] = { 9, 7, 11, 1327 },
			["Mythrugun|shekzeer"] = { 7, 9, -5, 1321 },
			["Rainbowrïder|shekzeer"] = { 9, 7, 11, 1328 },
			["Ryuuman|shekzeer"] = { 8, 8, 115, 1248 },
			["Vrct|shekzeer"] = { 16, 0, 31, 1236 },
			["Grumpyolbaby|shekzeer"] = { 4, 11, -22, 1068 },
			["Hopedieslast|shekzeer"] = { 4, 11, -4, 1068 },
			["Bàdcát|auberdine"] = { 3, 11, -31, 1298 },
			["Bobbysta|auberdine"] = { 3, 11, -40, 1298 },
			["Talbyfirst|shekzeer"] = { 7, 5, 57, 1166 },
			["Tastemydmg|shekzeer"] = { 6, 6, 17, 56 },
			["Tyralíon|shekzeer"] = { 6, 6, 17, 56 },
			["Triplecheese|shekzeer"] = { 3, 6, 2, 1374 },
			["Cherryontop|shekzeer"] = { 6, 2, 101, 1428 },
			["Madaurmada|shekzeer"] = { 5, 3, -50, 168 },
			["Knouckouds|auberdine"] = { 5, 2, 26, 1328 },
			["Makkezi|shekzeer"] = { 1, 6, -13, 83 },
			["Woodsboro|auberdine"] = { 5, 2, 26, 1328 },
			["Ziggemaster|shekzeer"] = { 1, 6, -11, 83 },
			["Btix|shekzeer"] = { 2, 4, 40, 5 },
			["Crazyskill|shekzeer"] = { 2, 4, -33, 1428 },
			["Madaurpapa|shekzeer"] = { 6, 0, 27, 1428 },
			["Satåna|garalon"] = { 6, 0, 29, 1169 },
			["Satånaz|shekzeer"] = { 6, 0, 6, 1236 },
			["Vrctx|shekzeer"] = { 6, 0, 29, 1169 },
			["Abdiwallahi|shekzeer"] = { 2, 3, 30, 1248 },
			["Dogfight|shekzeer"] = { 1, 4, -44, 1248 },
			["Ithildrin|mirage-raceway"] = { 4, 1, 57, 168 },
			["Kream|shekzeer"] = { 1, 4, 5, 317 },
			["Thepríest|mirage-raceway"] = { 1, 4, -35, 1392 },
			["Heallnah|shekzeer"] = { 0, 4, -33, 46 },
			["Kakalocko|shekzeer"] = { 1, 3, -1, 1376 },
			["Cuckmycoocon|shekzeer"] = { 1, 2, -3, 1412 },
			["Domnox|auberdine"] = { 0, 3, -10, 1220 },
			["Idontflinch|garalon"] = { 2, 1, 5, 1428 },
			["Nightstream|hoptallus"] = { 1, 2, 6, 1248 },
			["Tchaktchac|auberdine"] = { 0, 3, -10, 1220 },
			["Triplepizza|shekzeer"] = { 1, 2, -8, 1248 },
			["Angrycubanx|shekzeer"] = { 1, 1, 2, 1192 },
			["Bakomba|shekzeer"] = { 2, 0, 4, 337 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 316 },
			["Flárín|shekzeer"] = { 2, 0, 4, 335 },
			["Lilfeather|shekzeer"] = { 1, 1, -8, 1248 },
			["Qwanya|shekzeer"] = { 1, 1, 14, 1191 },
			["Coldcofeesux|shekzeer"] = { 0, 1, -5, 1248 },
			["Orestis|norushen"] = { 0, 1, -2, 167 },
		},
		[2] = {
			["Гаррош|flamegor"] = { 8, 2, 36, 168 },
			["Holylax|garalon"] = { 8, 1, 30, 168 },
			["Gnomitta|hoptallus"] = { 0, 8, 0, 150 },
			["Screwella|firemaw"] = { 0, 8, 0, 168 },
			["Lazinka|norushen"] = { 6, 1, 23, 168 },
			["Skorpiys|norushen"] = { 2, 0, 8, 168 },
			["Derxibro|shekzeer"] = { 1, 0, 4, 195 },
			["Savexx|shekzeer"] = { 1, 0, 4, 186 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 195 },
		},
	},
}

