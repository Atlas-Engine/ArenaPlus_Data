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
	built = 1796126421,
	builtText = "2026-12-01 07:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mbäppé|auberdine"] = { 6, 5, 116, 685 },
			["Talbyfirst|shekzeer"] = { 6, 5, 43, 686 },
			["Grumpyolbaby|shekzeer"] = { 2, 6, -27, 587 },
			["Hopedieslast|shekzeer"] = { 2, 6, -14, 587 },
			["Satåna|garalon"] = { 6, 0, 29, 689 },
			["Vrctx|shekzeer"] = { 6, 0, 29, 689 },
			["Savexx|shekzeer"] = { 2, 3, -19, 679 },
			["Angrycubanx|shekzeer"] = { 1, 1, 2, 712 },
			["Qwanya|shekzeer"] = { 1, 1, 14, 710 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Aquohard|shekzeer"] = { 17, 22, 308, 884 },
			["Hanteryaga|shekzeer"] = { 17, 22, 308, 767 },
			["Frannkytv|shekzeer"] = { 20, 15, 108, 732 },
			["Savexx|shekzeer"] = { 20, 15, 3, 679 },
			["Marlk|shekzeer"] = { 10, 11, 44, 822 },
			["Mbäppé|auberdine"] = { 11, 8, 211, 685 },
			["Ayvara|shekzeer"] = { 7, 9, -5, 851 },
			["Gitrdone|shekzeer"] = { 9, 7, 11, 847 },
			["Mythrugun|shekzeer"] = { 7, 9, -5, 840 },
			["Rainbowrïder|shekzeer"] = { 9, 7, 11, 848 },
			["Ryuuman|shekzeer"] = { 8, 8, 115, 767 },
			["Vrct|shekzeer"] = { 16, 0, 31, 756 },
			["Grumpyolbaby|shekzeer"] = { 4, 11, -22, 587 },
			["Hopedieslast|shekzeer"] = { 4, 11, -4, 587 },
			["Bàdcát|auberdine"] = { 3, 11, -31, 818 },
			["Bobbysta|auberdine"] = { 3, 11, -40, 818 },
			["Cherryontop|shekzeer"] = { 9, 4, 158, 947 },
			["Keyoo|shekzeer"] = { 9, 4, 26, 1052 },
			["Yezze|garalon"] = { 10, 3, 72, 982 },
			["Холлигерл|flamegor"] = { 10, 3, 66, 981 },
			["Talbyfirst|shekzeer"] = { 7, 5, 57, 686 },
			["Heallnah|shekzeer"] = { 5, 5, -8, 985 },
			["Ineo|shekzeer"] = { 3, 7, 40, 970 },
			["Triplecheese|shekzeer"] = { 3, 6, 2, 893 },
			["Knouckouds|auberdine"] = { 5, 2, 26, 848 },
			["Woodsboro|auberdine"] = { 5, 2, 26, 848 },
			["Crazyskill|shekzeer"] = { 2, 4, -33, 947 },
			["Madaurpapa|shekzeer"] = { 6, 0, 27, 947 },
			["Mythrugu|shekzeer"] = { 2, 4, -22, 1001 },
			["Satåna|garalon"] = { 6, 0, 29, 689 },
			["Satånaz|shekzeer"] = { 6, 0, 6, 756 },
			["Vrctx|shekzeer"] = { 6, 0, 29, 689 },
			["Abdiwallahi|shekzeer"] = { 2, 3, 30, 767 },
			["Angrywife|shekzeer"] = { 2, 3, -10, 1036 },
			["Dogfight|shekzeer"] = { 1, 4, -44, 767 },
			["Doublecheese|shekzeer"] = { 3, 2, 8, 984 },
			["Marlkx|shekzeer"] = { 1, 4, -18, 995 },
			["Srtdrippa|everlook"] = { 1, 4, -18, 995 },
			["Thepríest|mirage-raceway"] = { 1, 4, -35, 911 },
			["Enjoybro|shekzeer"] = { 1, 3, -27, 966 },
			["Kakalocko|shekzeer"] = { 1, 3, -1, 896 },
			["Kream|shekzeer"] = { 1, 3, -4, 947 },
			["Wheelkick|shekzeer"] = { 4, 0, 21, 964 },
			["Cuckmycoocon|shekzeer"] = { 1, 2, -3, 932 },
			["Derxi|shekzeer"] = { 2, 1, 9, 973 },
			["Domnox|auberdine"] = { 0, 3, -10, 740 },
			["Idontflinch|garalon"] = { 2, 1, 5, 947 },
			["Nightstream|hoptallus"] = { 1, 2, 6, 767 },
			["Tchaktchac|auberdine"] = { 0, 3, -10, 740 },
			["Triplepizza|shekzeer"] = { 1, 2, -8, 767 },
			["Angrycubanx|shekzeer"] = { 1, 1, 2, 712 },
			["Btix|shekzeer"] = { 1, 1, 19, 809 },
			["Lilfeather|shekzeer"] = { 1, 1, -8, 767 },
			["Qwanya|shekzeer"] = { 1, 1, 14, 710 },
			["ßlinkd|shekzeer"] = { 0, 2, -13, 992 },
			["ßonnießlue|shekzeer"] = { 0, 2, -32, 974 },
			["Taillung|shekzeer"] = { 2, 0, 8, 1006 },
			["Coldcofeesux|shekzeer"] = { 0, 1, -5, 767 },
			["Pizzapizza|shekzeer"] = { 0, 1, -19, 1082 },
			["Лордметал|flamegor"] = { 0, 1, -2, 1093 },
		},
		[2] = {
			["Lazinka|norushen"] = { 10, 1, 50, 1127 },
			["Missgrip|sulfuron"] = { 0, 10, 0, 1127 },
			["Рыкай|flamegor"] = { 0, 10, -31, 1127 },
			["Holylax|garalon"] = { 7, 0, 37, 1197 },
			["Гаррош|flamegor"] = { 6, 1, 35, 947 },
			["Aramorth|mirage-raceway"] = { 4, 0, 15, 1160 },
			["Skorpiys|norushen"] = { 3, 1, 12, 1161 },
			["Травоядность|flamegor"] = { 0, 4, 0, 1127 },
			["Deathlullaby|gehennas"] = { 0, 3, 0, 1163 },
			["Totemgodx|shekzeer"] = { 0, 3, -9, 1127 },
			["Batix|shekzeer"] = { 1, 0, 16, 1145 },
			["Savexx|shekzeer"] = { 1, 0, 4, 1127 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 1155 },
		},
	},
}

