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
	built = 1796122822,
	builtText = "2026-12-01 06:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Hanteryaga|shekzeer"] = { 6, 13, 111, 707 },
			["Frannkytv|shekzeer"] = { 10, 7, 49, 672 },
			["Savexx|shekzeer"] = { 10, 7, 17, 619 },
			["Ryuuman|shekzeer"] = { 8, 8, 115, 707 },
			["Grumpyolbaby|shekzeer"] = { 4, 11, -22, 527 },
			["Hopedieslast|shekzeer"] = { 4, 11, -4, 527 },
			["Mbäppé|auberdine"] = { 7, 5, 138, 625 },
			["Talbyfirst|shekzeer"] = { 7, 5, 57, 626 },
			["Vrct|shekzeer"] = { 10, 0, 20, 696 },
			["Satåna|garalon"] = { 6, 0, 29, 629 },
			["Vrctx|shekzeer"] = { 6, 0, 29, 629 },
			["Abdiwallahi|shekzeer"] = { 2, 3, 30, 707 },
			["Satånaz|shekzeer"] = { 5, 0, 5, 696 },
			["Dogfight|shekzeer"] = { 0, 3, -34, 707 },
			["Domnox|auberdine"] = { 0, 3, -10, 680 },
			["Nightstream|hoptallus"] = { 1, 2, 6, 707 },
			["Tchaktchac|auberdine"] = { 0, 3, -10, 680 },
			["Angrycubanx|shekzeer"] = { 1, 1, 2, 652 },
			["Lilfeather|shekzeer"] = { 1, 1, -8, 707 },
			["Qwanya|shekzeer"] = { 1, 1, 14, 650 },
			["Triplepizza|shekzeer"] = { 0, 2, -20, 707 },
			["Coldcofeesux|shekzeer"] = { 0, 1, -5, 707 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Aquohard|shekzeer"] = { 17, 22, 308, 824 },
			["Hanteryaga|shekzeer"] = { 17, 22, 308, 707 },
			["Frannkytv|shekzeer"] = { 20, 15, 108, 672 },
			["Savexx|shekzeer"] = { 20, 15, 3, 619 },
			["Marlk|shekzeer"] = { 10, 11, 44, 762 },
			["Mbäppé|auberdine"] = { 11, 8, 211, 625 },
			["Ayvara|shekzeer"] = { 7, 9, -5, 791 },
			["Gitrdone|shekzeer"] = { 9, 7, 11, 787 },
			["Mythrugun|shekzeer"] = { 7, 9, -5, 780 },
			["Rainbowrïder|shekzeer"] = { 9, 7, 11, 788 },
			["Ryuuman|shekzeer"] = { 8, 8, 115, 707 },
			["Vrct|shekzeer"] = { 16, 0, 31, 696 },
			["Grumpyolbaby|shekzeer"] = { 4, 11, -22, 527 },
			["Hopedieslast|shekzeer"] = { 4, 11, -4, 527 },
			["Bàdcát|auberdine"] = { 3, 11, -31, 758 },
			["Bobbysta|auberdine"] = { 3, 11, -40, 758 },
			["Cherryontop|shekzeer"] = { 9, 4, 158, 887 },
			["Keyoo|shekzeer"] = { 9, 4, 26, 992 },
			["Yezze|garalon"] = { 10, 3, 72, 922 },
			["Холлигерл|flamegor"] = { 10, 3, 66, 921 },
			["Talbyfirst|shekzeer"] = { 7, 5, 57, 626 },
			["Heallnah|shekzeer"] = { 5, 5, -8, 925 },
			["Ineo|shekzeer"] = { 3, 7, 40, 910 },
			["Triplecheese|shekzeer"] = { 3, 6, 2, 833 },
			["Knouckouds|auberdine"] = { 5, 2, 26, 788 },
			["Woodsboro|auberdine"] = { 5, 2, 26, 788 },
			["Crazyskill|shekzeer"] = { 2, 4, -33, 887 },
			["Madaurpapa|shekzeer"] = { 6, 0, 27, 887 },
			["Mythrugu|shekzeer"] = { 2, 4, -22, 941 },
			["Satåna|garalon"] = { 6, 0, 29, 629 },
			["Satånaz|shekzeer"] = { 6, 0, 6, 696 },
			["Vrctx|shekzeer"] = { 6, 0, 29, 629 },
			["Abdiwallahi|shekzeer"] = { 2, 3, 30, 707 },
			["Angrywife|shekzeer"] = { 2, 3, -10, 976 },
			["Dogfight|shekzeer"] = { 1, 4, -44, 707 },
			["Doublecheese|shekzeer"] = { 3, 2, 8, 924 },
			["Marlkx|shekzeer"] = { 1, 4, -18, 935 },
			["Srtdrippa|everlook"] = { 1, 4, -18, 935 },
			["Thepríest|mirage-raceway"] = { 1, 4, -35, 851 },
			["Enjoybro|shekzeer"] = { 1, 3, -27, 906 },
			["Kakalocko|shekzeer"] = { 1, 3, -1, 836 },
			["Kream|shekzeer"] = { 1, 3, -4, 887 },
			["Wheelkick|shekzeer"] = { 4, 0, 21, 904 },
			["Cuckmycoocon|shekzeer"] = { 1, 2, -3, 872 },
			["Derxi|shekzeer"] = { 2, 1, 9, 913 },
			["Domnox|auberdine"] = { 0, 3, -10, 680 },
			["Idontflinch|garalon"] = { 2, 1, 5, 887 },
			["Nightstream|hoptallus"] = { 1, 2, 6, 707 },
			["Tchaktchac|auberdine"] = { 0, 3, -10, 680 },
			["Triplepizza|shekzeer"] = { 1, 2, -8, 707 },
			["Angrycubanx|shekzeer"] = { 1, 1, 2, 652 },
			["Btix|shekzeer"] = { 1, 1, 19, 749 },
			["Lilfeather|shekzeer"] = { 1, 1, -8, 707 },
			["Qwanya|shekzeer"] = { 1, 1, 14, 650 },
			["ßlinkd|shekzeer"] = { 0, 2, -13, 932 },
			["ßonnießlue|shekzeer"] = { 0, 2, -32, 914 },
			["Taillung|shekzeer"] = { 2, 0, 8, 946 },
			["Coldcofeesux|shekzeer"] = { 0, 1, -5, 707 },
			["Pizzapizza|shekzeer"] = { 0, 1, -19, 1022 },
			["Лордметал|flamegor"] = { 0, 1, -2, 1033 },
		},
		[2] = {
			["Lazinka|norushen"] = { 10, 1, 50, 1067 },
			["Missgrip|sulfuron"] = { 0, 10, 0, 1067 },
			["Рыкай|flamegor"] = { 0, 10, -31, 1067 },
			["Holylax|garalon"] = { 7, 0, 37, 1137 },
			["Гаррош|flamegor"] = { 6, 1, 35, 887 },
			["Aramorth|mirage-raceway"] = { 4, 0, 15, 1100 },
			["Skorpiys|norushen"] = { 3, 1, 12, 1101 },
			["Травоядность|flamegor"] = { 0, 4, 0, 1067 },
			["Deathlullaby|gehennas"] = { 0, 3, 0, 1103 },
			["Totemgodx|shekzeer"] = { 0, 3, -9, 1067 },
			["Batix|shekzeer"] = { 1, 0, 16, 1085 },
			["Savexx|shekzeer"] = { 1, 0, 4, 1067 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 1095 },
		},
	},
}

