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
	built = 1796130024,
	builtText = "2026-12-01 08:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grumpyolbaby|shekzeer"] = { 2, 6, -27, 647 },
			["Hopedieslast|shekzeer"] = { 2, 6, -14, 647 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Aquohard|shekzeer"] = { 17, 22, 308, 944 },
			["Hanteryaga|shekzeer"] = { 17, 22, 308, 827 },
			["Frannkytv|shekzeer"] = { 20, 15, 108, 792 },
			["Savexx|shekzeer"] = { 20, 15, 3, 739 },
			["Marlk|shekzeer"] = { 10, 11, 44, 882 },
			["Mbäppé|auberdine"] = { 11, 8, 211, 745 },
			["Ayvara|shekzeer"] = { 7, 9, -5, 911 },
			["Gitrdone|shekzeer"] = { 9, 7, 11, 907 },
			["Mythrugun|shekzeer"] = { 7, 9, -5, 900 },
			["Rainbowrïder|shekzeer"] = { 9, 7, 11, 908 },
			["Ryuuman|shekzeer"] = { 8, 8, 115, 827 },
			["Vrct|shekzeer"] = { 16, 0, 31, 816 },
			["Grumpyolbaby|shekzeer"] = { 4, 11, -22, 647 },
			["Hopedieslast|shekzeer"] = { 4, 11, -4, 647 },
			["Bàdcát|auberdine"] = { 3, 11, -31, 878 },
			["Bobbysta|auberdine"] = { 3, 11, -40, 878 },
			["Cherryontop|shekzeer"] = { 9, 4, 158, 1007 },
			["Keyoo|shekzeer"] = { 9, 4, 26, 1112 },
			["Yezze|garalon"] = { 10, 3, 72, 1042 },
			["Холлигерл|flamegor"] = { 10, 3, 66, 1041 },
			["Talbyfirst|shekzeer"] = { 7, 5, 57, 746 },
			["Heallnah|shekzeer"] = { 5, 5, -8, 1045 },
			["Ineo|shekzeer"] = { 3, 7, 40, 1030 },
			["Triplecheese|shekzeer"] = { 3, 6, 2, 953 },
			["Knouckouds|auberdine"] = { 5, 2, 26, 908 },
			["Woodsboro|auberdine"] = { 5, 2, 26, 908 },
			["Crazyskill|shekzeer"] = { 2, 4, -33, 1007 },
			["Madaurpapa|shekzeer"] = { 6, 0, 27, 1007 },
			["Mythrugu|shekzeer"] = { 2, 4, -22, 1061 },
			["Satåna|garalon"] = { 6, 0, 29, 749 },
			["Satånaz|shekzeer"] = { 6, 0, 6, 816 },
			["Vrctx|shekzeer"] = { 6, 0, 29, 749 },
			["Abdiwallahi|shekzeer"] = { 2, 3, 30, 827 },
			["Angrywife|shekzeer"] = { 2, 3, -10, 1096 },
			["Dogfight|shekzeer"] = { 1, 4, -44, 827 },
			["Doublecheese|shekzeer"] = { 3, 2, 8, 1044 },
			["Marlkx|shekzeer"] = { 1, 4, -18, 1055 },
			["Srtdrippa|everlook"] = { 1, 4, -18, 1055 },
			["Thepríest|mirage-raceway"] = { 1, 4, -35, 971 },
			["Enjoybro|shekzeer"] = { 1, 3, -27, 1026 },
			["Kakalocko|shekzeer"] = { 1, 3, -1, 956 },
			["Kream|shekzeer"] = { 1, 3, -4, 1007 },
			["Wheelkick|shekzeer"] = { 4, 0, 21, 1024 },
			["Cuckmycoocon|shekzeer"] = { 1, 2, -3, 992 },
			["Derxi|shekzeer"] = { 2, 1, 9, 1033 },
			["Domnox|auberdine"] = { 0, 3, -10, 800 },
			["Idontflinch|garalon"] = { 2, 1, 5, 1007 },
			["Nightstream|hoptallus"] = { 1, 2, 6, 827 },
			["Tchaktchac|auberdine"] = { 0, 3, -10, 800 },
			["Triplepizza|shekzeer"] = { 1, 2, -8, 827 },
			["Angrycubanx|shekzeer"] = { 1, 1, 2, 772 },
			["Btix|shekzeer"] = { 1, 1, 19, 869 },
			["Lilfeather|shekzeer"] = { 1, 1, -8, 827 },
			["Qwanya|shekzeer"] = { 1, 1, 14, 770 },
			["ßlinkd|shekzeer"] = { 0, 2, -13, 1052 },
			["ßonnießlue|shekzeer"] = { 0, 2, -32, 1034 },
			["Taillung|shekzeer"] = { 2, 0, 8, 1066 },
			["Coldcofeesux|shekzeer"] = { 0, 1, -5, 827 },
			["Pizzapizza|shekzeer"] = { 0, 1, -19, 1142 },
			["Лордметал|flamegor"] = { 0, 1, -2, 1153 },
		},
		[2] = {
			["Lazinka|norushen"] = { 10, 1, 50, 1187 },
			["Missgrip|sulfuron"] = { 0, 10, 0, 1187 },
			["Рыкай|flamegor"] = { 0, 10, -31, 1187 },
			["Holylax|garalon"] = { 7, 0, 37, 1257 },
			["Гаррош|flamegor"] = { 6, 1, 35, 1007 },
			["Aramorth|mirage-raceway"] = { 4, 0, 15, 1220 },
			["Skorpiys|norushen"] = { 3, 1, 12, 1221 },
			["Травоядность|flamegor"] = { 0, 4, 0, 1187 },
			["Deathlullaby|gehennas"] = { 0, 3, 0, 1223 },
			["Totemgodx|shekzeer"] = { 0, 3, -9, 1187 },
			["Batix|shekzeer"] = { 1, 0, 16, 1205 },
			["Savexx|shekzeer"] = { 1, 0, 4, 1187 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 1216 },
		},
	},
}

