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
	built = 1798020027,
	builtText = "2026-12-23 05:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Цианидвектор|flamegor"] = { 12, 11, 9, 581 },
			["Kream|shekzeer"] = { 12, 10, 38, 583 },
			["Mix|shekzeer"] = { 7, 10, 118, 466 },
			["Nightstream|hoptallus"] = { 7, 10, 82, 466 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 568 },
			["Hayvanqt|shekzeer"] = { 6, 7, 87, 680 },
			["Gavno|shekzeer"] = { 11, 1, 18, 646 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 646 },
			["Cheruz|mirage-raceway"] = { 3, 5, 4, 710 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 646 },
			["Myk|shekzeer"] = { 5, 3, 26, 702 },
			["Jaakùx|shekzeer"] = { 2, 5, 42, 678 },
			["Frannkytv|shekzeer"] = { 3, 2, 5, 701 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 646 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 630 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 627 },
			["Blèsséd|shekzeer"] = { 0, 3, -16, 646 },
			["Makkezi|shekzeer"] = { 0, 3, -17, 646 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 466 },
			["Dkv|garalon"] = { 0, 2, -11, 711 },
			["Madapasaax|shekzeer"] = { 1, 1, -14, 646 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 12, 11, 36, 583 },
			["Цианидвектор|flamegor"] = { 12, 11, 9, 581 },
			["Myk|shekzeer"] = { 11, 9, 48, 702 },
			["Nightstream|hoptallus"] = { 10, 10, 129, 466 },
			["Mix|shekzeer"] = { 8, 10, 139, 466 },
			["Hayvanqt|shekzeer"] = { 7, 9, 88, 680 },
			["Jaakúx|shekzeer"] = { 8, 8, 0, 760 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 568 },
			["Skyráw|shekzeer"] = { 8, 5, 37, 723 },
			["Stopfear|shekzeer"] = { 8, 5, 157, 767 },
			["Представьте|flamegor"] = { 7, 6, 12, 879 },
			["Пристилюк|flamegor"] = { 7, 6, 12, 891 },
			["Савона|flamegor"] = { 6, 7, -10, 898 },
			["Сэнжер|flamegor"] = { 5, 8, 33, 806 },
			["Gavno|shekzeer"] = { 11, 1, 18, 646 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 646 },
			["Grâdoxo|shekzeer"] = { 5, 6, 73, 755 },
			["Biggestegoeu|shekzeer"] = { 9, 0, 39, 780 },
			["Ilir|everlook"] = { 6, 3, 6, 826 },
			["Synci|shekzeer"] = { 6, 3, 6, 826 },
			["Cheruz|mirage-raceway"] = { 3, 5, 4, 710 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 646 },
			["Frannkytv|shekzeer"] = { 5, 3, 6, 701 },
			["Jaakùx|shekzeer"] = { 2, 5, 42, 678 },
			["Brazqr|shekzeer"] = { 2, 4, -23, 789 },
			["Rofmagex|mirage-raceway"] = { 2, 4, -33, 788 },
			["Blèsséd|shekzeer"] = { 0, 5, -24, 646 },
			["Brazqrx|shekzeer"] = { 2, 3, -9, 840 },
			["Makkezi|shekzeer"] = { 0, 5, -30, 646 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 646 },
			["Commitment|shekzeer"] = { 1, 3, 0, 738 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 630 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 627 },
			["Rodnichekx|shekzeer"] = { 0, 3, -22, 837 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 466 },
			["Вполпинка|flamegor"] = { 0, 3, -22, 826 },
			["Dkv|garalon"] = { 0, 2, -11, 711 },
			["Madapasaax|shekzeer"] = { 1, 1, -14, 646 },
			["Taillung|shekzeer"] = { 1, 1, -14, 740 },
			["Xúén|shekzeer"] = { 1, 1, 19, 797 },
		},
	},
}

