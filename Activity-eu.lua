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
	built = 1796140831,
	builtText = "2026-12-01 11:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bakomba|shekzeer"] = { 2, 0, 4, 97 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 76 },
			["Flárín|shekzeer"] = { 2, 0, 4, 95 },
			["Kream|shekzeer"] = { 0, 2, -2, 77 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bakomba|shekzeer"] = { 2, 0, 4, 97 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 76 },
			["Flárín|shekzeer"] = { 2, 0, 4, 95 },
			["Kream|shekzeer"] = { 0, 2, -2, 77 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bakomba|shekzeer"] = { 2, 0, 4, 97 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 76 },
			["Flárín|shekzeer"] = { 2, 0, 4, 95 },
			["Kream|shekzeer"] = { 0, 2, -2, 77 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Aquohard|shekzeer"] = { 17, 22, 308, 1124 },
			["Hanteryaga|shekzeer"] = { 17, 22, 308, 1008 },
			["Frannkytv|shekzeer"] = { 20, 15, 108, 972 },
			["Savexx|shekzeer"] = { 20, 15, 3, 920 },
			["Marlk|shekzeer"] = { 10, 11, 44, 1062 },
			["Mbäppé|auberdine"] = { 11, 8, 211, 925 },
			["Ayvara|shekzeer"] = { 7, 9, -5, 1091 },
			["Gitrdone|shekzeer"] = { 9, 7, 11, 1087 },
			["Mythrugun|shekzeer"] = { 7, 9, -5, 1081 },
			["Rainbowrïder|shekzeer"] = { 9, 7, 11, 1088 },
			["Ryuuman|shekzeer"] = { 8, 8, 115, 1008 },
			["Vrct|shekzeer"] = { 16, 0, 31, 996 },
			["Grumpyolbaby|shekzeer"] = { 4, 11, -22, 828 },
			["Hopedieslast|shekzeer"] = { 4, 11, -4, 828 },
			["Bàdcát|auberdine"] = { 3, 11, -31, 1058 },
			["Bobbysta|auberdine"] = { 3, 11, -40, 1058 },
			["Cherryontop|shekzeer"] = { 9, 4, 158, 1188 },
			["Keyoo|shekzeer"] = { 9, 4, 26, 1292 },
			["Yezze|garalon"] = { 10, 3, 72, 1223 },
			["Холлигерл|flamegor"] = { 10, 3, 66, 1221 },
			["Talbyfirst|shekzeer"] = { 7, 5, 57, 926 },
			["Heallnah|shekzeer"] = { 5, 5, -8, 1225 },
			["Ineo|shekzeer"] = { 3, 7, 40, 1210 },
			["Triplecheese|shekzeer"] = { 3, 6, 2, 1133 },
			["Knouckouds|auberdine"] = { 5, 2, 26, 1088 },
			["Woodsboro|auberdine"] = { 5, 2, 26, 1088 },
			["Crazyskill|shekzeer"] = { 2, 4, -33, 1188 },
			["Kream|shekzeer"] = { 1, 5, -6, 77 },
			["Madaurpapa|shekzeer"] = { 6, 0, 27, 1188 },
			["Mythrugu|shekzeer"] = { 2, 4, -22, 1241 },
			["Satåna|garalon"] = { 6, 0, 29, 929 },
			["Satånaz|shekzeer"] = { 6, 0, 6, 996 },
			["Vrctx|shekzeer"] = { 6, 0, 29, 929 },
			["Abdiwallahi|shekzeer"] = { 2, 3, 30, 1008 },
			["Angrywife|shekzeer"] = { 2, 3, -10, 1277 },
			["Dogfight|shekzeer"] = { 1, 4, -44, 1008 },
			["Doublecheese|shekzeer"] = { 3, 2, 8, 1224 },
			["Marlkx|shekzeer"] = { 1, 4, -18, 1235 },
			["Srtdrippa|everlook"] = { 1, 4, -18, 1235 },
			["Thepríest|mirage-raceway"] = { 1, 4, -35, 1152 },
			["Enjoybro|shekzeer"] = { 1, 3, -27, 1206 },
			["Kakalocko|shekzeer"] = { 1, 3, -1, 1136 },
			["Wheelkick|shekzeer"] = { 4, 0, 21, 1205 },
			["Cuckmycoocon|shekzeer"] = { 1, 2, -3, 1172 },
			["Derxi|shekzeer"] = { 2, 1, 9, 1213 },
			["Domnox|auberdine"] = { 0, 3, -10, 980 },
			["Idontflinch|garalon"] = { 2, 1, 5, 1188 },
			["Nightstream|hoptallus"] = { 1, 2, 6, 1008 },
			["Tchaktchac|auberdine"] = { 0, 3, -10, 980 },
			["Triplepizza|shekzeer"] = { 1, 2, -8, 1008 },
			["Angrycubanx|shekzeer"] = { 1, 1, 2, 952 },
			["Bakomba|shekzeer"] = { 2, 0, 4, 97 },
			["Btix|shekzeer"] = { 1, 1, 19, 1049 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 76 },
			["Flárín|shekzeer"] = { 2, 0, 4, 95 },
			["Lilfeather|shekzeer"] = { 1, 1, -8, 1008 },
			["Qwanya|shekzeer"] = { 1, 1, 14, 950 },
			["ßlinkd|shekzeer"] = { 0, 2, -13, 1232 },
			["ßonnießlue|shekzeer"] = { 0, 2, -32, 1214 },
			["Taillung|shekzeer"] = { 2, 0, 8, 1246 },
			["Coldcofeesux|shekzeer"] = { 0, 1, -5, 1008 },
			["Pizzapizza|shekzeer"] = { 0, 1, -19, 1322 },
			["Лордметал|flamegor"] = { 0, 1, -2, 1334 },
		},
		[2] = {
			["Lazinka|norushen"] = { 10, 1, 50, 1368 },
			["Missgrip|sulfuron"] = { 0, 10, 0, 1368 },
			["Рыкай|flamegor"] = { 0, 10, -31, 1368 },
			["Holylax|garalon"] = { 7, 0, 37, 1437 },
			["Гаррош|flamegor"] = { 6, 1, 35, 1188 },
			["Aramorth|mirage-raceway"] = { 4, 0, 15, 1400 },
			["Skorpiys|norushen"] = { 3, 1, 12, 1401 },
			["Травоядность|flamegor"] = { 0, 4, 0, 1368 },
			["Deathlullaby|gehennas"] = { 0, 3, 0, 1403 },
			["Totemgodx|shekzeer"] = { 0, 3, -9, 1368 },
			["Batix|shekzeer"] = { 1, 0, 16, 1385 },
			["Savexx|shekzeer"] = { 1, 0, 4, 1368 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 1396 },
		},
	},
}

