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
	built = 1796119225,
	builtText = "2026-12-01 05:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Hanteryaga|shekzeer"] = { 6, 13, 111, 647 },
			["Frannkytv|shekzeer"] = { 10, 7, 49, 612 },
			["Savexx|shekzeer"] = { 10, 7, 17, 559 },
			["Marlk|shekzeer"] = { 6, 10, -2, 702 },
			["Ryuuman|shekzeer"] = { 8, 8, 115, 647 },
			["Grumpyolbaby|shekzeer"] = { 4, 11, -22, 467 },
			["Hopedieslast|shekzeer"] = { 4, 11, -4, 467 },
			["Bàdcát|auberdine"] = { 3, 11, -31, 698 },
			["Bobbysta|auberdine"] = { 3, 11, -40, 698 },
			["Mbäppé|auberdine"] = { 7, 5, 138, 565 },
			["Talbyfirst|shekzeer"] = { 7, 5, 57, 566 },
			["Vrct|shekzeer"] = { 10, 0, 20, 636 },
			["Satåna|garalon"] = { 6, 0, 29, 569 },
			["Vrctx|shekzeer"] = { 6, 0, 29, 569 },
			["Abdiwallahi|shekzeer"] = { 2, 3, 30, 647 },
			["Satånaz|shekzeer"] = { 5, 0, 5, 636 },
			["Dogfight|shekzeer"] = { 0, 3, -34, 647 },
			["Domnox|auberdine"] = { 0, 3, -10, 620 },
			["Nightstream|hoptallus"] = { 1, 2, 6, 647 },
			["Tchaktchac|auberdine"] = { 0, 3, -10, 620 },
			["Angrycubanx|shekzeer"] = { 1, 1, 2, 592 },
			["Btix|shekzeer"] = { 1, 1, 19, 689 },
			["Lilfeather|shekzeer"] = { 1, 1, -8, 647 },
			["Qwanya|shekzeer"] = { 1, 1, 14, 590 },
			["Triplepizza|shekzeer"] = { 0, 2, -20, 647 },
			["Coldcofeesux|shekzeer"] = { 0, 1, -5, 647 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Aquohard|shekzeer"] = { 17, 22, 308, 764 },
			["Hanteryaga|shekzeer"] = { 17, 22, 308, 647 },
			["Frannkytv|shekzeer"] = { 20, 15, 108, 612 },
			["Savexx|shekzeer"] = { 20, 15, 3, 559 },
			["Marlk|shekzeer"] = { 10, 11, 44, 702 },
			["Mbäppé|auberdine"] = { 11, 8, 211, 565 },
			["Ayvara|shekzeer"] = { 7, 9, -5, 731 },
			["Gitrdone|shekzeer"] = { 9, 7, 11, 727 },
			["Mythrugun|shekzeer"] = { 7, 9, -5, 720 },
			["Rainbowrïder|shekzeer"] = { 9, 7, 11, 728 },
			["Ryuuman|shekzeer"] = { 8, 8, 115, 647 },
			["Vrct|shekzeer"] = { 16, 0, 31, 636 },
			["Grumpyolbaby|shekzeer"] = { 4, 11, -22, 467 },
			["Hopedieslast|shekzeer"] = { 4, 11, -4, 467 },
			["Bàdcát|auberdine"] = { 3, 11, -31, 698 },
			["Bobbysta|auberdine"] = { 3, 11, -40, 698 },
			["Cherryontop|shekzeer"] = { 9, 4, 158, 827 },
			["Keyoo|shekzeer"] = { 9, 4, 26, 932 },
			["Yezze|garalon"] = { 10, 3, 72, 862 },
			["Холлигерл|flamegor"] = { 10, 3, 66, 861 },
			["Talbyfirst|shekzeer"] = { 7, 5, 57, 566 },
			["Heallnah|shekzeer"] = { 5, 5, -8, 865 },
			["Ineo|shekzeer"] = { 3, 7, 40, 850 },
			["Triplecheese|shekzeer"] = { 3, 6, 2, 773 },
			["Knouckouds|auberdine"] = { 5, 2, 26, 728 },
			["Woodsboro|auberdine"] = { 5, 2, 26, 728 },
			["Crazyskill|shekzeer"] = { 2, 4, -33, 827 },
			["Madaurpapa|shekzeer"] = { 6, 0, 27, 827 },
			["Mythrugu|shekzeer"] = { 2, 4, -22, 881 },
			["Satåna|garalon"] = { 6, 0, 29, 569 },
			["Satånaz|shekzeer"] = { 6, 0, 6, 636 },
			["Vrctx|shekzeer"] = { 6, 0, 29, 569 },
			["Abdiwallahi|shekzeer"] = { 2, 3, 30, 647 },
			["Angrywife|shekzeer"] = { 2, 3, -10, 916 },
			["Dogfight|shekzeer"] = { 1, 4, -44, 647 },
			["Doublecheese|shekzeer"] = { 3, 2, 8, 864 },
			["Marlkx|shekzeer"] = { 1, 4, -18, 875 },
			["Srtdrippa|everlook"] = { 1, 4, -18, 875 },
			["Thepríest|mirage-raceway"] = { 1, 4, -35, 791 },
			["Enjoybro|shekzeer"] = { 1, 3, -27, 846 },
			["Kakalocko|shekzeer"] = { 1, 3, -1, 776 },
			["Kream|shekzeer"] = { 1, 3, -4, 827 },
			["Wheelkick|shekzeer"] = { 4, 0, 21, 844 },
			["Cuckmycoocon|shekzeer"] = { 1, 2, -3, 812 },
			["Derxi|shekzeer"] = { 2, 1, 9, 853 },
			["Domnox|auberdine"] = { 0, 3, -10, 620 },
			["Idontflinch|garalon"] = { 2, 1, 5, 827 },
			["Nightstream|hoptallus"] = { 1, 2, 6, 647 },
			["Tchaktchac|auberdine"] = { 0, 3, -10, 620 },
			["Triplepizza|shekzeer"] = { 1, 2, -8, 647 },
			["Angrycubanx|shekzeer"] = { 1, 1, 2, 592 },
			["Btix|shekzeer"] = { 1, 1, 19, 689 },
			["Lilfeather|shekzeer"] = { 1, 1, -8, 647 },
			["Qwanya|shekzeer"] = { 1, 1, 14, 590 },
			["ßlinkd|shekzeer"] = { 0, 2, -13, 872 },
			["ßonnießlue|shekzeer"] = { 0, 2, -32, 854 },
			["Taillung|shekzeer"] = { 2, 0, 8, 886 },
			["Coldcofeesux|shekzeer"] = { 0, 1, -5, 647 },
			["Pizzapizza|shekzeer"] = { 0, 1, -19, 962 },
			["Лордметал|flamegor"] = { 0, 1, -2, 973 },
		},
		[2] = {
			["Lazinka|norushen"] = { 10, 1, 50, 1007 },
			["Missgrip|sulfuron"] = { 0, 10, 0, 1007 },
			["Рыкай|flamegor"] = { 0, 10, -31, 1007 },
			["Holylax|garalon"] = { 7, 0, 37, 1077 },
			["Гаррош|flamegor"] = { 6, 1, 35, 827 },
			["Aramorth|mirage-raceway"] = { 4, 0, 15, 1040 },
			["Skorpiys|norushen"] = { 3, 1, 12, 1041 },
			["Травоядность|flamegor"] = { 0, 4, 0, 1007 },
			["Deathlullaby|gehennas"] = { 0, 3, 0, 1043 },
			["Totemgodx|shekzeer"] = { 0, 3, -9, 1007 },
			["Batix|shekzeer"] = { 1, 0, 16, 1025 },
			["Savexx|shekzeer"] = { 1, 0, 4, 1007 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 1036 },
		},
	},
}

