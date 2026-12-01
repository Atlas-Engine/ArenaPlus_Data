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
	built = 1796144424,
	builtText = "2026-12-01 12:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[2] = {
			["Derxibro|shekzeer"] = { 1, 0, 4, 15 },
			["Savexx|shekzeer"] = { 1, 0, 4, 6 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 15 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bakomba|shekzeer"] = { 2, 0, 4, 156 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 136 },
			["Flárín|shekzeer"] = { 2, 0, 4, 155 },
			["Kream|shekzeer"] = { 0, 2, -2, 137 },
		},
		[2] = {
			["Derxibro|shekzeer"] = { 1, 0, 4, 15 },
			["Savexx|shekzeer"] = { 1, 0, 4, 6 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 15 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bakomba|shekzeer"] = { 2, 0, 4, 156 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 136 },
			["Flárín|shekzeer"] = { 2, 0, 4, 155 },
			["Kream|shekzeer"] = { 0, 2, -2, 137 },
		},
		[2] = {
			["Derxibro|shekzeer"] = { 1, 0, 4, 15 },
			["Savexx|shekzeer"] = { 1, 0, 4, 6 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 15 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bakomba|shekzeer"] = { 2, 0, 4, 156 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 136 },
			["Flárín|shekzeer"] = { 2, 0, 4, 155 },
			["Kream|shekzeer"] = { 0, 2, -2, 137 },
		},
		[2] = {
			["Derxibro|shekzeer"] = { 1, 0, 4, 15 },
			["Savexx|shekzeer"] = { 1, 0, 4, 6 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 15 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Aquohard|shekzeer"] = { 17, 22, 308, 1184 },
			["Hanteryaga|shekzeer"] = { 17, 22, 308, 1067 },
			["Frannkytv|shekzeer"] = { 20, 15, 108, 1032 },
			["Savexx|shekzeer"] = { 20, 15, 3, 979 },
			["Marlk|shekzeer"] = { 10, 11, 44, 1122 },
			["Mbäppé|auberdine"] = { 11, 8, 211, 985 },
			["Ayvara|shekzeer"] = { 7, 9, -5, 1151 },
			["Gitrdone|shekzeer"] = { 9, 7, 11, 1147 },
			["Mythrugun|shekzeer"] = { 7, 9, -5, 1140 },
			["Rainbowrïder|shekzeer"] = { 9, 7, 11, 1148 },
			["Ryuuman|shekzeer"] = { 8, 8, 115, 1067 },
			["Vrct|shekzeer"] = { 16, 0, 31, 1056 },
			["Grumpyolbaby|shekzeer"] = { 4, 11, -22, 887 },
			["Hopedieslast|shekzeer"] = { 4, 11, -4, 887 },
			["Bàdcát|auberdine"] = { 3, 11, -31, 1118 },
			["Bobbysta|auberdine"] = { 3, 11, -40, 1118 },
			["Cherryontop|shekzeer"] = { 9, 4, 158, 1247 },
			["Keyoo|shekzeer"] = { 9, 4, 26, 1352 },
			["Yezze|garalon"] = { 10, 3, 72, 1282 },
			["Холлигерл|flamegor"] = { 10, 3, 66, 1281 },
			["Talbyfirst|shekzeer"] = { 7, 5, 57, 986 },
			["Heallnah|shekzeer"] = { 5, 5, -8, 1285 },
			["Ineo|shekzeer"] = { 3, 7, 40, 1270 },
			["Triplecheese|shekzeer"] = { 3, 6, 2, 1193 },
			["Knouckouds|auberdine"] = { 5, 2, 26, 1148 },
			["Woodsboro|auberdine"] = { 5, 2, 26, 1148 },
			["Crazyskill|shekzeer"] = { 2, 4, -33, 1247 },
			["Kream|shekzeer"] = { 1, 5, -6, 137 },
			["Madaurpapa|shekzeer"] = { 6, 0, 27, 1247 },
			["Mythrugu|shekzeer"] = { 2, 4, -22, 1301 },
			["Satåna|garalon"] = { 6, 0, 29, 989 },
			["Satånaz|shekzeer"] = { 6, 0, 6, 1056 },
			["Vrctx|shekzeer"] = { 6, 0, 29, 989 },
			["Abdiwallahi|shekzeer"] = { 2, 3, 30, 1067 },
			["Angrywife|shekzeer"] = { 2, 3, -10, 1336 },
			["Dogfight|shekzeer"] = { 1, 4, -44, 1067 },
			["Doublecheese|shekzeer"] = { 3, 2, 8, 1284 },
			["Marlkx|shekzeer"] = { 1, 4, -18, 1295 },
			["Srtdrippa|everlook"] = { 1, 4, -18, 1295 },
			["Thepríest|mirage-raceway"] = { 1, 4, -35, 1211 },
			["Enjoybro|shekzeer"] = { 1, 3, -27, 1266 },
			["Kakalocko|shekzeer"] = { 1, 3, -1, 1196 },
			["Wheelkick|shekzeer"] = { 4, 0, 21, 1264 },
			["Cuckmycoocon|shekzeer"] = { 1, 2, -3, 1232 },
			["Derxi|shekzeer"] = { 2, 1, 9, 1273 },
			["Domnox|auberdine"] = { 0, 3, -10, 1040 },
			["Idontflinch|garalon"] = { 2, 1, 5, 1247 },
			["Nightstream|hoptallus"] = { 1, 2, 6, 1067 },
			["Tchaktchac|auberdine"] = { 0, 3, -10, 1040 },
			["Triplepizza|shekzeer"] = { 1, 2, -8, 1067 },
			["Angrycubanx|shekzeer"] = { 1, 1, 2, 1012 },
			["Bakomba|shekzeer"] = { 2, 0, 4, 156 },
			["Btix|shekzeer"] = { 1, 1, 19, 1109 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 136 },
			["Flárín|shekzeer"] = { 2, 0, 4, 155 },
			["Lilfeather|shekzeer"] = { 1, 1, -8, 1067 },
			["Qwanya|shekzeer"] = { 1, 1, 14, 1010 },
			["ßlinkd|shekzeer"] = { 0, 2, -13, 1292 },
			["ßonnießlue|shekzeer"] = { 0, 2, -32, 1274 },
			["Taillung|shekzeer"] = { 2, 0, 8, 1306 },
			["Coldcofeesux|shekzeer"] = { 0, 1, -5, 1067 },
			["Pizzapizza|shekzeer"] = { 0, 1, -19, 1382 },
			["Лордметал|flamegor"] = { 0, 1, -2, 1393 },
		},
		[2] = {
			["Lazinka|norushen"] = { 10, 1, 50, 1427 },
			["Missgrip|sulfuron"] = { 0, 10, 0, 1427 },
			["Рыкай|flamegor"] = { 0, 10, -31, 1427 },
			["Гаррош|flamegor"] = { 6, 1, 35, 1247 },
			["Травоядность|flamegor"] = { 0, 4, 0, 1427 },
			["Totemgodx|shekzeer"] = { 0, 3, -9, 1427 },
			["Savexx|shekzeer"] = { 2, 0, 8, 6 },
			["Derxibro|shekzeer"] = { 1, 0, 4, 15 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 15 },
		},
	},
}

