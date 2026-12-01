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
	built = 1796112027,
	builtText = "2026-12-01 03:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Grumpyolbaby|shekzeer"] = { 2, 6, -27, 347 },
			["Hopedieslast|shekzeer"] = { 2, 6, -14, 347 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Aquohard|shekzeer"] = { 16, 21, 297, 644 },
			["Hanteryaga|shekzeer"] = { 16, 21, 297, 527 },
			["Frannkytv|shekzeer"] = { 19, 15, 93, 492 },
			["Savexx|shekzeer"] = { 19, 15, -6, 439 },
			["Marlk|shekzeer"] = { 10, 11, 44, 582 },
			["Mbäppé|auberdine"] = { 11, 8, 211, 445 },
			["Ayvara|shekzeer"] = { 7, 9, -5, 611 },
			["Gitrdone|shekzeer"] = { 9, 7, 11, 607 },
			["Mythrugun|shekzeer"] = { 7, 9, -5, 600 },
			["Rainbowrïder|shekzeer"] = { 9, 7, 11, 608 },
			["Ryuuman|shekzeer"] = { 8, 8, 115, 527 },
			["Vrct|shekzeer"] = { 16, 0, 31, 516 },
			["Grumpyolbaby|shekzeer"] = { 4, 11, -22, 347 },
			["Hopedieslast|shekzeer"] = { 4, 11, -4, 347 },
			["Bàdcát|auberdine"] = { 3, 11, -31, 578 },
			["Bobbysta|auberdine"] = { 3, 11, -40, 578 },
			["Talbyfirst|shekzeer"] = { 7, 5, 57, 446 },
			["Triplecheese|shekzeer"] = { 3, 6, 2, 653 },
			["Cherryontop|shekzeer"] = { 6, 2, 101, 707 },
			["Knouckouds|auberdine"] = { 5, 2, 26, 608 },
			["Woodsboro|auberdine"] = { 5, 2, 26, 608 },
			["Crazyskill|shekzeer"] = { 2, 4, -33, 707 },
			["Madaurpapa|shekzeer"] = { 6, 0, 27, 707 },
			["Satåna|garalon"] = { 6, 0, 29, 449 },
			["Satånaz|shekzeer"] = { 6, 0, 6, 516 },
			["Vrctx|shekzeer"] = { 6, 0, 29, 449 },
			["Abdiwallahi|shekzeer"] = { 2, 3, 30, 527 },
			["Dogfight|shekzeer"] = { 1, 4, -44, 527 },
			["Thepríest|mirage-raceway"] = { 1, 4, -35, 672 },
			["Kakalocko|shekzeer"] = { 1, 3, -1, 656 },
			["Cuckmycoocon|shekzeer"] = { 1, 2, -3, 692 },
			["Domnox|auberdine"] = { 0, 3, -10, 500 },
			["Idontflinch|garalon"] = { 2, 1, 5, 707 },
			["Kream|shekzeer"] = { 1, 2, 7, 707 },
			["Nightstream|hoptallus"] = { 1, 2, 6, 527 },
			["Tchaktchac|auberdine"] = { 0, 3, -10, 500 },
			["Triplepizza|shekzeer"] = { 1, 2, -8, 527 },
			["Angrycubanx|shekzeer"] = { 1, 1, 2, 472 },
			["Btix|shekzeer"] = { 1, 1, 19, 569 },
			["Lilfeather|shekzeer"] = { 1, 1, -8, 527 },
			["Qwanya|shekzeer"] = { 1, 1, 14, 470 },
			["Coldcofeesux|shekzeer"] = { 0, 1, -5, 527 },
		},
		[2] = {
			["Гаррош|flamegor"] = { 0, 1, 0, 707 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Aquohard|shekzeer"] = { 17, 22, 308, 644 },
			["Hanteryaga|shekzeer"] = { 17, 22, 308, 527 },
			["Frannkytv|shekzeer"] = { 20, 15, 108, 492 },
			["Savexx|shekzeer"] = { 20, 15, 3, 439 },
			["Marlk|shekzeer"] = { 10, 11, 44, 582 },
			["Mbäppé|auberdine"] = { 11, 8, 211, 445 },
			["Ayvara|shekzeer"] = { 7, 9, -5, 611 },
			["Gitrdone|shekzeer"] = { 9, 7, 11, 607 },
			["Mythrugun|shekzeer"] = { 7, 9, -5, 600 },
			["Rainbowrïder|shekzeer"] = { 9, 7, 11, 608 },
			["Ryuuman|shekzeer"] = { 8, 8, 115, 527 },
			["Vrct|shekzeer"] = { 16, 0, 31, 516 },
			["Grumpyolbaby|shekzeer"] = { 4, 11, -22, 347 },
			["Hopedieslast|shekzeer"] = { 4, 11, -4, 347 },
			["Bàdcát|auberdine"] = { 3, 11, -31, 578 },
			["Bobbysta|auberdine"] = { 3, 11, -40, 578 },
			["Cherryontop|shekzeer"] = { 9, 4, 158, 707 },
			["Keyoo|shekzeer"] = { 9, 4, 26, 812 },
			["Yezze|garalon"] = { 10, 3, 72, 743 },
			["Холлигерл|flamegor"] = { 10, 3, 66, 741 },
			["Talbyfirst|shekzeer"] = { 7, 5, 57, 446 },
			["Heallnah|shekzeer"] = { 5, 5, -8, 745 },
			["Ineo|shekzeer"] = { 3, 7, 40, 730 },
			["Triplecheese|shekzeer"] = { 3, 6, 2, 653 },
			["Knouckouds|auberdine"] = { 5, 2, 26, 608 },
			["Woodsboro|auberdine"] = { 5, 2, 26, 608 },
			["Crazyskill|shekzeer"] = { 2, 4, -33, 707 },
			["Madaurpapa|shekzeer"] = { 6, 0, 27, 707 },
			["Mythrugu|shekzeer"] = { 2, 4, -22, 761 },
			["Satåna|garalon"] = { 6, 0, 29, 449 },
			["Satånaz|shekzeer"] = { 6, 0, 6, 516 },
			["Vrctx|shekzeer"] = { 6, 0, 29, 449 },
			["Abdiwallahi|shekzeer"] = { 2, 3, 30, 527 },
			["Angrywife|shekzeer"] = { 2, 3, -10, 797 },
			["Dogfight|shekzeer"] = { 1, 4, -44, 527 },
			["Doublecheese|shekzeer"] = { 3, 2, 8, 744 },
			["Marlkx|shekzeer"] = { 1, 4, -18, 755 },
			["Srtdrippa|everlook"] = { 1, 4, -18, 755 },
			["Thepríest|mirage-raceway"] = { 1, 4, -35, 672 },
			["Enjoybro|shekzeer"] = { 1, 3, -27, 726 },
			["Kakalocko|shekzeer"] = { 1, 3, -1, 656 },
			["Kream|shekzeer"] = { 1, 3, -4, 707 },
			["Wheelkick|shekzeer"] = { 4, 0, 21, 724 },
			["Cuckmycoocon|shekzeer"] = { 1, 2, -3, 692 },
			["Derxi|shekzeer"] = { 2, 1, 9, 733 },
			["Domnox|auberdine"] = { 0, 3, -10, 500 },
			["Idontflinch|garalon"] = { 2, 1, 5, 707 },
			["Nightstream|hoptallus"] = { 1, 2, 6, 527 },
			["Tchaktchac|auberdine"] = { 0, 3, -10, 500 },
			["Triplepizza|shekzeer"] = { 1, 2, -8, 527 },
			["Angrycubanx|shekzeer"] = { 1, 1, 2, 472 },
			["Btix|shekzeer"] = { 1, 1, 19, 569 },
			["Lilfeather|shekzeer"] = { 1, 1, -8, 527 },
			["Qwanya|shekzeer"] = { 1, 1, 14, 470 },
			["ßlinkd|shekzeer"] = { 0, 2, -13, 752 },
			["ßonnießlue|shekzeer"] = { 0, 2, -32, 734 },
			["Taillung|shekzeer"] = { 2, 0, 8, 766 },
			["Coldcofeesux|shekzeer"] = { 0, 1, -5, 527 },
			["Pizzapizza|shekzeer"] = { 0, 1, -19, 842 },
			["Лордметал|flamegor"] = { 0, 1, -2, 854 },
		},
		[2] = {
			["Lazinka|norushen"] = { 10, 1, 50, 887 },
			["Missgrip|sulfuron"] = { 0, 10, 0, 887 },
			["Рыкай|flamegor"] = { 0, 10, -31, 887 },
			["Holylax|garalon"] = { 7, 0, 37, 957 },
			["Гаррош|flamegor"] = { 6, 1, 35, 707 },
			["Aramorth|mirage-raceway"] = { 4, 0, 15, 920 },
			["Skorpiys|norushen"] = { 3, 1, 12, 921 },
			["Травоядность|flamegor"] = { 0, 4, 0, 887 },
			["Deathlullaby|gehennas"] = { 0, 3, 0, 923 },
			["Totemgodx|shekzeer"] = { 0, 3, -9, 887 },
			["Batix|shekzeer"] = { 1, 0, 16, 905 },
			["Savexx|shekzeer"] = { 1, 0, 4, 887 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 916 },
		},
	},
}

