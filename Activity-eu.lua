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
	built = 1796133627,
	builtText = "2026-12-01 09:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grumpyolbaby|shekzeer"] = { 2, 6, -27, 707 },
			["Hopedieslast|shekzeer"] = { 2, 6, -14, 707 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Aquohard|shekzeer"] = { 17, 22, 308, 1004 },
			["Hanteryaga|shekzeer"] = { 17, 22, 308, 887 },
			["Frannkytv|shekzeer"] = { 20, 15, 108, 852 },
			["Savexx|shekzeer"] = { 20, 15, 3, 799 },
			["Marlk|shekzeer"] = { 10, 11, 44, 942 },
			["Mbäppé|auberdine"] = { 11, 8, 211, 805 },
			["Ayvara|shekzeer"] = { 7, 9, -5, 971 },
			["Gitrdone|shekzeer"] = { 9, 7, 11, 967 },
			["Mythrugun|shekzeer"] = { 7, 9, -5, 960 },
			["Rainbowrïder|shekzeer"] = { 9, 7, 11, 968 },
			["Ryuuman|shekzeer"] = { 8, 8, 115, 887 },
			["Vrct|shekzeer"] = { 16, 0, 31, 876 },
			["Grumpyolbaby|shekzeer"] = { 4, 11, -22, 707 },
			["Hopedieslast|shekzeer"] = { 4, 11, -4, 707 },
			["Bàdcát|auberdine"] = { 3, 11, -31, 938 },
			["Bobbysta|auberdine"] = { 3, 11, -40, 938 },
			["Cherryontop|shekzeer"] = { 9, 4, 158, 1067 },
			["Keyoo|shekzeer"] = { 9, 4, 26, 1172 },
			["Yezze|garalon"] = { 10, 3, 72, 1103 },
			["Холлигерл|flamegor"] = { 10, 3, 66, 1101 },
			["Talbyfirst|shekzeer"] = { 7, 5, 57, 806 },
			["Heallnah|shekzeer"] = { 5, 5, -8, 1105 },
			["Ineo|shekzeer"] = { 3, 7, 40, 1090 },
			["Triplecheese|shekzeer"] = { 3, 6, 2, 1013 },
			["Knouckouds|auberdine"] = { 5, 2, 26, 968 },
			["Woodsboro|auberdine"] = { 5, 2, 26, 968 },
			["Crazyskill|shekzeer"] = { 2, 4, -33, 1067 },
			["Madaurpapa|shekzeer"] = { 6, 0, 27, 1067 },
			["Mythrugu|shekzeer"] = { 2, 4, -22, 1121 },
			["Satåna|garalon"] = { 6, 0, 29, 809 },
			["Satånaz|shekzeer"] = { 6, 0, 6, 876 },
			["Vrctx|shekzeer"] = { 6, 0, 29, 809 },
			["Abdiwallahi|shekzeer"] = { 2, 3, 30, 887 },
			["Angrywife|shekzeer"] = { 2, 3, -10, 1157 },
			["Dogfight|shekzeer"] = { 1, 4, -44, 887 },
			["Doublecheese|shekzeer"] = { 3, 2, 8, 1104 },
			["Marlkx|shekzeer"] = { 1, 4, -18, 1115 },
			["Srtdrippa|everlook"] = { 1, 4, -18, 1115 },
			["Thepríest|mirage-raceway"] = { 1, 4, -35, 1032 },
			["Enjoybro|shekzeer"] = { 1, 3, -27, 1086 },
			["Kakalocko|shekzeer"] = { 1, 3, -1, 1016 },
			["Kream|shekzeer"] = { 1, 3, -4, 1067 },
			["Wheelkick|shekzeer"] = { 4, 0, 21, 1084 },
			["Cuckmycoocon|shekzeer"] = { 1, 2, -3, 1052 },
			["Derxi|shekzeer"] = { 2, 1, 9, 1093 },
			["Domnox|auberdine"] = { 0, 3, -10, 860 },
			["Idontflinch|garalon"] = { 2, 1, 5, 1067 },
			["Nightstream|hoptallus"] = { 1, 2, 6, 887 },
			["Tchaktchac|auberdine"] = { 0, 3, -10, 860 },
			["Triplepizza|shekzeer"] = { 1, 2, -8, 887 },
			["Angrycubanx|shekzeer"] = { 1, 1, 2, 832 },
			["Btix|shekzeer"] = { 1, 1, 19, 929 },
			["Lilfeather|shekzeer"] = { 1, 1, -8, 887 },
			["Qwanya|shekzeer"] = { 1, 1, 14, 830 },
			["ßlinkd|shekzeer"] = { 0, 2, -13, 1112 },
			["ßonnießlue|shekzeer"] = { 0, 2, -32, 1094 },
			["Taillung|shekzeer"] = { 2, 0, 8, 1126 },
			["Coldcofeesux|shekzeer"] = { 0, 1, -5, 887 },
			["Pizzapizza|shekzeer"] = { 0, 1, -19, 1202 },
			["Лордметал|flamegor"] = { 0, 1, -2, 1214 },
		},
		[2] = {
			["Lazinka|norushen"] = { 10, 1, 50, 1247 },
			["Missgrip|sulfuron"] = { 0, 10, 0, 1247 },
			["Рыкай|flamegor"] = { 0, 10, -31, 1247 },
			["Holylax|garalon"] = { 7, 0, 37, 1317 },
			["Гаррош|flamegor"] = { 6, 1, 35, 1067 },
			["Aramorth|mirage-raceway"] = { 4, 0, 15, 1280 },
			["Skorpiys|norushen"] = { 3, 1, 12, 1281 },
			["Травоядность|flamegor"] = { 0, 4, 0, 1247 },
			["Deathlullaby|gehennas"] = { 0, 3, 0, 1283 },
			["Totemgodx|shekzeer"] = { 0, 3, -9, 1247 },
			["Batix|shekzeer"] = { 1, 0, 16, 1265 },
			["Savexx|shekzeer"] = { 1, 0, 4, 1247 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 1276 },
		},
	},
}

