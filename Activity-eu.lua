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
	built = 1795968024,
	builtText = "2026-11-29 11:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Conservé|shekzeer"] = { 3, 3, -2, 31 },
			["Zabir|everlook"] = { 3, 3, -14, 35 },
			["Hitofzaza|shekzeer"] = { 2, 0, 6, 24 },
		},
		[2] = {
			["Deathlullaby|gehennas"] = { 6, 5, 344, 26 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Conservé|shekzeer"] = { 6, 3, 37, 31 },
			["Zabir|everlook"] = { 6, 3, 18, 35 },
			["Brazqrx|shekzeer"] = { 3, 3, -10, 65 },
			["Deepshelter|shekzeer"] = { 1, 5, -24, 107 },
			["Doublecheese|shekzeer"] = { 3, 3, -15, 62 },
			["Kakalocko|shekzeer"] = { 4, 2, 29, 73 },
			["Ashbringr|shekzeer"] = { 1, 4, -17, 152 },
			["Zirkniaq|shekzeer"] = { 3, 1, 41, 107 },
			["Hitofzaza|shekzeer"] = { 2, 0, 6, 24 },
			["Nightstream|hoptallus"] = { 2, 0, 29, 107 },
		},
		[2] = {
			["Deathlullaby|gehennas"] = { 6, 5, 344, 26 },
			["Holylax|garalon"] = { 7, 0, 39, 166 },
			["Cendriier|auberdine"] = { 1, 3, 96, 86 },
			["Doublecheese|shekzeer"] = { 1, 0, 20, 107 },
			["Screwella|firemaw"] = { 1, 0, 96, 107 },
			["Therealfq|shekzeer"] = { 1, 0, 0, 174 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Conservé|shekzeer"] = { 6, 3, 37, 31 },
			["Zabir|everlook"] = { 6, 3, 18, 35 },
			["Kakalocko|shekzeer"] = { 6, 2, 58, 73 },
			["Brazqrx|shekzeer"] = { 3, 3, -10, 65 },
			["Deepshelter|shekzeer"] = { 1, 5, -24, 107 },
			["Doublecheese|shekzeer"] = { 3, 3, -15, 62 },
			["Ashbringr|shekzeer"] = { 1, 4, -17, 152 },
			["Zirkniaq|shekzeer"] = { 3, 1, 41, 107 },
			["Hitofzaza|shekzeer"] = { 2, 0, 6, 24 },
			["Nightstream|hoptallus"] = { 2, 0, 29, 107 },
		},
		[2] = {
			["Deathlullaby|gehennas"] = { 6, 5, 344, 26 },
			["Aramorth|mirage-raceway"] = { 7, 0, 28, 190 },
			["Holylax|garalon"] = { 7, 0, 39, 166 },
			["Skorpiys|norushen"] = { 7, 0, 37, 181 },
			["Cendriier|auberdine"] = { 1, 3, 96, 86 },
			["Doublecheese|shekzeer"] = { 1, 0, 20, 107 },
			["Screwella|firemaw"] = { 1, 0, 96, 107 },
			["Therealfq|shekzeer"] = { 1, 0, 0, 174 },
			["Weaverok|shekzeer"] = { 1, 0, 1, 181 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Conservé|shekzeer"] = { 6, 3, 37, 31 },
			["Zabir|everlook"] = { 6, 3, 18, 35 },
			["Kakalocko|shekzeer"] = { 6, 2, 58, 73 },
			["Brazqrx|shekzeer"] = { 3, 3, -10, 65 },
			["Deepshelter|shekzeer"] = { 1, 5, -24, 107 },
			["Doublecheese|shekzeer"] = { 3, 3, -15, 62 },
			["Ashbringr|shekzeer"] = { 1, 4, -17, 152 },
			["Zirkniaq|shekzeer"] = { 3, 1, 41, 107 },
			["Hitofzaza|shekzeer"] = { 2, 0, 6, 24 },
			["Nightstream|hoptallus"] = { 2, 0, 29, 107 },
		},
		[2] = {
			["Deathlullaby|gehennas"] = { 6, 5, 344, 26 },
			["Aramorth|mirage-raceway"] = { 7, 0, 28, 190 },
			["Holylax|garalon"] = { 7, 0, 39, 166 },
			["Skorpiys|norushen"] = { 7, 0, 37, 181 },
			["Cendriier|auberdine"] = { 1, 3, 96, 86 },
			["Doublecheese|shekzeer"] = { 1, 0, 20, 107 },
			["Screwella|firemaw"] = { 1, 0, 96, 107 },
			["Therealfq|shekzeer"] = { 1, 0, 0, 174 },
			["Weaverok|shekzeer"] = { 1, 0, 1, 181 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Btix|shekzeer"] = { 17, 11, 416, 920 },
			["Durianlover|shekzeer"] = { 16, 9, 94, 1007 },
			["Zok|shekzeer"] = { 16, 9, 72, 1024 },
			["Froheostern|shekzeer"] = { 18, 6, 101, 1164 },
			["Sugarbear|shekzeer"] = { 19, 5, 426, 1166 },
			["Brazqrx|shekzeer"] = { 9, 11, -20, 65 },
			["Weaverok|shekzeer"] = { 8, 11, -46, 1100 },
			["Сенжермэн|flamegor"] = { 9, 9, -22, 983 },
			["Jakamaestro|shekzeer"] = { 12, 4, 64, 986 },
			["ßonnießlue|shekzeer"] = { 12, 4, 36, 988 },
			["Kakalocko|shekzeer"] = { 8, 7, 45, 73 },
			["Holyknightlx|shekzeer"] = { 6, 8, -9, 953 },
			["Roels|shekzeer"] = { 6, 8, -4, 954 },
			["Savexx|shekzeer"] = { 6, 8, -39, 1166 },
			["ßlinkd|shekzeer"] = { 8, 6, 37, 1021 },
			["Domnox|auberdine"] = { 9, 4, 50, 958 },
			["Huanita|shekzeer"] = { 3, 10, -45, 1263 },
			["Lilfeather|shekzeer"] = { 9, 4, -13, 827 },
			["Onehitwonder|garalon"] = { 5, 8, 54, 1007 },
			["Paloun|auberdine"] = { 9, 4, 54, 958 },
			["Tackiella|shekzeer"] = { 3, 10, -42, 1263 },
			["Ayvara|shekzeer"] = { 6, 6, -9, 1007 },
			["Mythrugun|shekzeer"] = { 6, 6, -9, 1007 },
			["Brazqr|shekzeer"] = { 7, 4, 36, 1060 },
			["Commitment|shekzeer"] = { 5, 6, -34, 1032 },
			["Suenelos|shekzeer"] = { 5, 6, -12, 1026 },
			["Dóris|ook-ook"] = { 5, 5, 16, 954 },
			["Hexencheriff|garalon"] = { 1, 9, -52, 950 },
			["Conservé|shekzeer"] = { 6, 3, 37, 31 },
			["Ineo|shekzeer"] = { 2, 7, -20, 969 },
			["Skyráw|shekzeer"] = { 3, 6, -43, 1187 },
			["Zabir|everlook"] = { 6, 3, 18, 35 },
			["Drumåndbåss|shekzeer"] = { 2, 6, -40, 1099 },
			["Frannkytv|shekzeer"] = { 5, 3, 101, 1016 },
			["Тнэш|flamegor"] = { 2, 6, -40, 1098 },
			["Bachna|shekzeer"] = { 2, 5, 12, 1165 },
			["Cavitaas|ook-ook"] = { 5, 2, 5, 909 },
			["Lúná|ook-ook"] = { 0, 7, -38, 1016 },
			["Sixtyzen|everlook"] = { 5, 2, 5, 827 },
			["Smashbangz|shekzeer"] = { 5, 2, 38, 1052 },
			["Wutàngclan|ook-ook"] = { 5, 2, 33, 955 },
			["Сочныиочень|flamegor"] = { 4, 3, 0, 1182 },
			["Эрмантраутх|flamegor"] = { 4, 3, -2, 1007 },
			["Deepshelter|shekzeer"] = { 1, 5, -24, 107 },
			["Doublecheese|shekzeer"] = { 3, 3, -15, 62 },
			["Ashbringr|shekzeer"] = { 1, 4, -17, 152 },
			["Marlkx|shekzeer"] = { 2, 3, -12, 1268 },
			["Mbäppé|auberdine"] = { 2, 3, 43, 1181 },
			["Nightstream|hoptallus"] = { 4, 1, 38, 107 },
			["Orestis|norushen"] = { 1, 4, -25, 1187 },
			["Betix|shekzeer"] = { 3, 1, 31, 1067 },
			["Biggestegoeu|shekzeer"] = { 3, 1, 11, 876 },
			["Crazyskill|shekzeer"] = { 4, 0, 8, 1393 },
			["Ithildrin|mirage-raceway"] = { 3, 1, 19, 1007 },
			["Shockpowé|shekzeer"] = { 1, 3, -4, 1209 },
			["Yhwatch|shekzeer"] = { 3, 1, 12, 875 },
			["Zipzipzapzap|shekzeer"] = { 1, 3, -30, 827 },
			["Zirkniaq|shekzeer"] = { 3, 1, 41, 107 },
			["Idontflinch|garalon"] = { 1, 2, -26, 1007 },
			["Kennyk|shekzeer"] = { 0, 3, -14, 1389 },
			["Rodnichek|shekzeer"] = { 3, 0, 15, 1376 },
			["Salawatgetir|garalon"] = { 2, 1, 16, 1007 },
			["Talbyfirst|shekzeer"] = { 1, 2, 18, 1011 },
			["Coldcofeesux|shekzeer"] = { 0, 2, -15, 1187 },
			["Hitofzaza|shekzeer"] = { 2, 0, 6, 24 },
			["Derxibro|shekzeer"] = { 1, 0, 9, 1353 },
			["Mwaniel|auberdine"] = { 0, 1, -8, 943 },
			["Stopfear|shekzeer"] = { 0, 1, 0, 987 },
			["Wasabî|auberdine"] = { 0, 1, -9, 942 },
			["Zhili|hoptallus"] = { 0, 1, -8, 1187 },
		},
		[2] = {
			["Deathlullaby|gehennas"] = { 6, 5, 344, 26 },
			["Aramorth|mirage-raceway"] = { 7, 0, 28, 190 },
			["Holylax|garalon"] = { 7, 0, 39, 166 },
			["Skorpiys|norushen"] = { 7, 0, 37, 181 },
			["Cendriier|auberdine"] = { 3, 3, 288, 86 },
			["Crazyskill|shekzeer"] = { 2, 3, 192, 1393 },
			["Savexx|shekzeer"] = { 4, 0, 28, 1438 },
			["Doublecheese|shekzeer"] = { 1, 0, 20, 107 },
			["Screwella|firemaw"] = { 1, 0, 96, 107 },
			["Therealfq|shekzeer"] = { 1, 0, 0, 174 },
			["Weaverok|shekzeer"] = { 1, 0, 1, 181 },
		},
	},
}

