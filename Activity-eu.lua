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
	built = 1796115623,
	builtText = "2026-12-01 04:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Aquohard|shekzeer"] = { 6, 13, 111, 704 },
			["Hanteryaga|shekzeer"] = { 6, 13, 111, 587 },
			["Frannkytv|shekzeer"] = { 10, 7, 49, 552 },
			["Savexx|shekzeer"] = { 10, 7, 17, 499 },
			["Marlk|shekzeer"] = { 6, 10, -2, 642 },
			["Ryuuman|shekzeer"] = { 8, 8, 115, 587 },
			["Grumpyolbaby|shekzeer"] = { 4, 11, -22, 407 },
			["Hopedieslast|shekzeer"] = { 4, 11, -4, 407 },
			["Vrct|shekzeer"] = { 15, 0, 30, 576 },
			["Bàdcát|auberdine"] = { 3, 11, -31, 638 },
			["Bobbysta|auberdine"] = { 3, 11, -40, 638 },
			["Gitrdone|shekzeer"] = { 7, 5, 15, 667 },
			["Mbäppé|auberdine"] = { 7, 5, 138, 505 },
			["Rainbowrïder|shekzeer"] = { 7, 5, 15, 668 },
			["Talbyfirst|shekzeer"] = { 7, 5, 57, 506 },
			["Ayvara|shekzeer"] = { 5, 5, 21, 671 },
			["Mythrugun|shekzeer"] = { 5, 5, 21, 660 },
			["Knouckouds|auberdine"] = { 5, 2, 26, 668 },
			["Woodsboro|auberdine"] = { 5, 2, 26, 668 },
			["Satåna|garalon"] = { 6, 0, 29, 509 },
			["Vrctx|shekzeer"] = { 6, 0, 29, 509 },
			["Abdiwallahi|shekzeer"] = { 2, 3, 30, 587 },
			["Satånaz|shekzeer"] = { 5, 0, 5, 576 },
			["Triplecheese|shekzeer"] = { 2, 3, 7, 713 },
			["Kakalocko|shekzeer"] = { 1, 3, -1, 716 },
			["Dogfight|shekzeer"] = { 0, 3, -34, 587 },
			["Domnox|auberdine"] = { 0, 3, -10, 560 },
			["Nightstream|hoptallus"] = { 1, 2, 6, 587 },
			["Tchaktchac|auberdine"] = { 0, 3, -10, 560 },
			["Angrycubanx|shekzeer"] = { 1, 1, 2, 532 },
			["Btix|shekzeer"] = { 1, 1, 19, 629 },
			["Lilfeather|shekzeer"] = { 1, 1, -8, 587 },
			["Qwanya|shekzeer"] = { 1, 1, 14, 530 },
			["Triplepizza|shekzeer"] = { 0, 2, -20, 587 },
			["Coldcofeesux|shekzeer"] = { 0, 1, -5, 587 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Aquohard|shekzeer"] = { 17, 22, 308, 704 },
			["Hanteryaga|shekzeer"] = { 17, 22, 308, 587 },
			["Frannkytv|shekzeer"] = { 20, 15, 108, 552 },
			["Savexx|shekzeer"] = { 20, 15, 3, 499 },
			["Marlk|shekzeer"] = { 10, 11, 44, 642 },
			["Mbäppé|auberdine"] = { 11, 8, 211, 505 },
			["Ayvara|shekzeer"] = { 7, 9, -5, 671 },
			["Gitrdone|shekzeer"] = { 9, 7, 11, 667 },
			["Mythrugun|shekzeer"] = { 7, 9, -5, 660 },
			["Rainbowrïder|shekzeer"] = { 9, 7, 11, 668 },
			["Ryuuman|shekzeer"] = { 8, 8, 115, 587 },
			["Vrct|shekzeer"] = { 16, 0, 31, 576 },
			["Grumpyolbaby|shekzeer"] = { 4, 11, -22, 407 },
			["Hopedieslast|shekzeer"] = { 4, 11, -4, 407 },
			["Bàdcát|auberdine"] = { 3, 11, -31, 638 },
			["Bobbysta|auberdine"] = { 3, 11, -40, 638 },
			["Cherryontop|shekzeer"] = { 9, 4, 158, 767 },
			["Keyoo|shekzeer"] = { 9, 4, 26, 872 },
			["Yezze|garalon"] = { 10, 3, 72, 802 },
			["Холлигерл|flamegor"] = { 10, 3, 66, 801 },
			["Talbyfirst|shekzeer"] = { 7, 5, 57, 506 },
			["Heallnah|shekzeer"] = { 5, 5, -8, 805 },
			["Ineo|shekzeer"] = { 3, 7, 40, 790 },
			["Triplecheese|shekzeer"] = { 3, 6, 2, 713 },
			["Knouckouds|auberdine"] = { 5, 2, 26, 668 },
			["Woodsboro|auberdine"] = { 5, 2, 26, 668 },
			["Crazyskill|shekzeer"] = { 2, 4, -33, 767 },
			["Madaurpapa|shekzeer"] = { 6, 0, 27, 767 },
			["Mythrugu|shekzeer"] = { 2, 4, -22, 821 },
			["Satåna|garalon"] = { 6, 0, 29, 509 },
			["Satånaz|shekzeer"] = { 6, 0, 6, 576 },
			["Vrctx|shekzeer"] = { 6, 0, 29, 509 },
			["Abdiwallahi|shekzeer"] = { 2, 3, 30, 587 },
			["Angrywife|shekzeer"] = { 2, 3, -10, 856 },
			["Dogfight|shekzeer"] = { 1, 4, -44, 587 },
			["Doublecheese|shekzeer"] = { 3, 2, 8, 804 },
			["Marlkx|shekzeer"] = { 1, 4, -18, 815 },
			["Srtdrippa|everlook"] = { 1, 4, -18, 815 },
			["Thepríest|mirage-raceway"] = { 1, 4, -35, 731 },
			["Enjoybro|shekzeer"] = { 1, 3, -27, 786 },
			["Kakalocko|shekzeer"] = { 1, 3, -1, 716 },
			["Kream|shekzeer"] = { 1, 3, -4, 767 },
			["Wheelkick|shekzeer"] = { 4, 0, 21, 784 },
			["Cuckmycoocon|shekzeer"] = { 1, 2, -3, 752 },
			["Derxi|shekzeer"] = { 2, 1, 9, 793 },
			["Domnox|auberdine"] = { 0, 3, -10, 560 },
			["Idontflinch|garalon"] = { 2, 1, 5, 767 },
			["Nightstream|hoptallus"] = { 1, 2, 6, 587 },
			["Tchaktchac|auberdine"] = { 0, 3, -10, 560 },
			["Triplepizza|shekzeer"] = { 1, 2, -8, 587 },
			["Angrycubanx|shekzeer"] = { 1, 1, 2, 532 },
			["Btix|shekzeer"] = { 1, 1, 19, 629 },
			["Lilfeather|shekzeer"] = { 1, 1, -8, 587 },
			["Qwanya|shekzeer"] = { 1, 1, 14, 530 },
			["ßlinkd|shekzeer"] = { 0, 2, -13, 812 },
			["ßonnießlue|shekzeer"] = { 0, 2, -32, 794 },
			["Taillung|shekzeer"] = { 2, 0, 8, 826 },
			["Coldcofeesux|shekzeer"] = { 0, 1, -5, 587 },
			["Pizzapizza|shekzeer"] = { 0, 1, -19, 902 },
			["Лордметал|flamegor"] = { 0, 1, -2, 913 },
		},
		[2] = {
			["Lazinka|norushen"] = { 10, 1, 50, 947 },
			["Missgrip|sulfuron"] = { 0, 10, 0, 947 },
			["Рыкай|flamegor"] = { 0, 10, -31, 947 },
			["Holylax|garalon"] = { 7, 0, 37, 1017 },
			["Гаррош|flamegor"] = { 6, 1, 35, 767 },
			["Aramorth|mirage-raceway"] = { 4, 0, 15, 980 },
			["Skorpiys|norushen"] = { 3, 1, 12, 981 },
			["Травоядность|flamegor"] = { 0, 4, 0, 947 },
			["Deathlullaby|gehennas"] = { 0, 3, 0, 983 },
			["Totemgodx|shekzeer"] = { 0, 3, -9, 947 },
			["Batix|shekzeer"] = { 1, 0, 16, 965 },
			["Savexx|shekzeer"] = { 1, 0, 4, 947 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 976 },
		},
	},
}

