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
	built = 1796137227,
	builtText = "2026-12-01 10:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Bakomba|shekzeer"] = { 2, 0, 4, 37 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 16 },
			["Flárín|shekzeer"] = { 2, 0, 4, 35 },
			["Kream|shekzeer"] = { 0, 2, -2, 17 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bakomba|shekzeer"] = { 2, 0, 4, 37 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 16 },
			["Flárín|shekzeer"] = { 2, 0, 4, 35 },
			["Kream|shekzeer"] = { 0, 2, -2, 17 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bakomba|shekzeer"] = { 2, 0, 4, 37 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 16 },
			["Flárín|shekzeer"] = { 2, 0, 4, 35 },
			["Kream|shekzeer"] = { 0, 2, -2, 17 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bakomba|shekzeer"] = { 2, 0, 4, 37 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 16 },
			["Flárín|shekzeer"] = { 2, 0, 4, 35 },
			["Kream|shekzeer"] = { 0, 2, -2, 17 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Aquohard|shekzeer"] = { 17, 22, 308, 1064 },
			["Hanteryaga|shekzeer"] = { 17, 22, 308, 947 },
			["Frannkytv|shekzeer"] = { 20, 15, 108, 912 },
			["Savexx|shekzeer"] = { 20, 15, 3, 859 },
			["Marlk|shekzeer"] = { 10, 11, 44, 1002 },
			["Mbäppé|auberdine"] = { 11, 8, 211, 865 },
			["Ayvara|shekzeer"] = { 7, 9, -5, 1031 },
			["Gitrdone|shekzeer"] = { 9, 7, 11, 1027 },
			["Mythrugun|shekzeer"] = { 7, 9, -5, 1020 },
			["Rainbowrïder|shekzeer"] = { 9, 7, 11, 1028 },
			["Ryuuman|shekzeer"] = { 8, 8, 115, 947 },
			["Vrct|shekzeer"] = { 16, 0, 31, 936 },
			["Grumpyolbaby|shekzeer"] = { 4, 11, -22, 767 },
			["Hopedieslast|shekzeer"] = { 4, 11, -4, 767 },
			["Bàdcát|auberdine"] = { 3, 11, -31, 998 },
			["Bobbysta|auberdine"] = { 3, 11, -40, 998 },
			["Cherryontop|shekzeer"] = { 9, 4, 158, 1127 },
			["Keyoo|shekzeer"] = { 9, 4, 26, 1232 },
			["Yezze|garalon"] = { 10, 3, 72, 1163 },
			["Холлигерл|flamegor"] = { 10, 3, 66, 1161 },
			["Talbyfirst|shekzeer"] = { 7, 5, 57, 866 },
			["Heallnah|shekzeer"] = { 5, 5, -8, 1165 },
			["Ineo|shekzeer"] = { 3, 7, 40, 1150 },
			["Triplecheese|shekzeer"] = { 3, 6, 2, 1073 },
			["Knouckouds|auberdine"] = { 5, 2, 26, 1028 },
			["Woodsboro|auberdine"] = { 5, 2, 26, 1028 },
			["Crazyskill|shekzeer"] = { 2, 4, -33, 1127 },
			["Kream|shekzeer"] = { 1, 5, -6, 17 },
			["Madaurpapa|shekzeer"] = { 6, 0, 27, 1127 },
			["Mythrugu|shekzeer"] = { 2, 4, -22, 1181 },
			["Satåna|garalon"] = { 6, 0, 29, 869 },
			["Satånaz|shekzeer"] = { 6, 0, 6, 936 },
			["Vrctx|shekzeer"] = { 6, 0, 29, 869 },
			["Abdiwallahi|shekzeer"] = { 2, 3, 30, 947 },
			["Angrywife|shekzeer"] = { 2, 3, -10, 1217 },
			["Dogfight|shekzeer"] = { 1, 4, -44, 947 },
			["Doublecheese|shekzeer"] = { 3, 2, 8, 1164 },
			["Marlkx|shekzeer"] = { 1, 4, -18, 1175 },
			["Srtdrippa|everlook"] = { 1, 4, -18, 1175 },
			["Thepríest|mirage-raceway"] = { 1, 4, -35, 1092 },
			["Enjoybro|shekzeer"] = { 1, 3, -27, 1146 },
			["Kakalocko|shekzeer"] = { 1, 3, -1, 1076 },
			["Wheelkick|shekzeer"] = { 4, 0, 21, 1144 },
			["Cuckmycoocon|shekzeer"] = { 1, 2, -3, 1112 },
			["Derxi|shekzeer"] = { 2, 1, 9, 1153 },
			["Domnox|auberdine"] = { 0, 3, -10, 920 },
			["Idontflinch|garalon"] = { 2, 1, 5, 1127 },
			["Nightstream|hoptallus"] = { 1, 2, 6, 947 },
			["Tchaktchac|auberdine"] = { 0, 3, -10, 920 },
			["Triplepizza|shekzeer"] = { 1, 2, -8, 947 },
			["Angrycubanx|shekzeer"] = { 1, 1, 2, 892 },
			["Bakomba|shekzeer"] = { 2, 0, 4, 37 },
			["Btix|shekzeer"] = { 1, 1, 19, 989 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 16 },
			["Flárín|shekzeer"] = { 2, 0, 4, 35 },
			["Lilfeather|shekzeer"] = { 1, 1, -8, 947 },
			["Qwanya|shekzeer"] = { 1, 1, 14, 890 },
			["ßlinkd|shekzeer"] = { 0, 2, -13, 1172 },
			["ßonnießlue|shekzeer"] = { 0, 2, -32, 1154 },
			["Taillung|shekzeer"] = { 2, 0, 8, 1186 },
			["Coldcofeesux|shekzeer"] = { 0, 1, -5, 947 },
			["Pizzapizza|shekzeer"] = { 0, 1, -19, 1262 },
			["Лордметал|flamegor"] = { 0, 1, -2, 1274 },
		},
		[2] = {
			["Lazinka|norushen"] = { 10, 1, 50, 1307 },
			["Missgrip|sulfuron"] = { 0, 10, 0, 1307 },
			["Рыкай|flamegor"] = { 0, 10, -31, 1307 },
			["Holylax|garalon"] = { 7, 0, 37, 1377 },
			["Гаррош|flamegor"] = { 6, 1, 35, 1127 },
			["Aramorth|mirage-raceway"] = { 4, 0, 15, 1340 },
			["Skorpiys|norushen"] = { 3, 1, 12, 1341 },
			["Травоядность|flamegor"] = { 0, 4, 0, 1307 },
			["Deathlullaby|gehennas"] = { 0, 3, 0, 1343 },
			["Totemgodx|shekzeer"] = { 0, 3, -9, 1307 },
			["Batix|shekzeer"] = { 1, 0, 16, 1325 },
			["Savexx|shekzeer"] = { 1, 0, 4, 1307 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 1336 },
		},
	},
}

