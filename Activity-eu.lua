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
	built = 1798023624,
	builtText = "2026-12-23 06:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Цианидвектор|flamegor"] = { 12, 11, 9, 641 },
			["Kream|shekzeer"] = { 12, 8, 48, 643 },
			["Mix|shekzeer"] = { 7, 10, 118, 526 },
			["Nightstream|hoptallus"] = { 7, 10, 82, 526 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 628 },
			["Gavno|shekzeer"] = { 11, 1, 18, 706 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 706 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 706 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 706 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 690 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 687 },
			["Blèsséd|shekzeer"] = { 0, 3, -16, 706 },
			["Makkezi|shekzeer"] = { 0, 3, -17, 706 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 526 },
			["Madapasaax|shekzeer"] = { 1, 1, -14, 706 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 12, 11, 36, 643 },
			["Цианидвектор|flamegor"] = { 12, 11, 9, 641 },
			["Myk|shekzeer"] = { 11, 9, 48, 762 },
			["Nightstream|hoptallus"] = { 10, 10, 129, 526 },
			["Mix|shekzeer"] = { 8, 10, 139, 526 },
			["Hayvanqt|shekzeer"] = { 7, 9, 88, 740 },
			["Jaakúx|shekzeer"] = { 8, 8, 0, 820 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 628 },
			["Skyráw|shekzeer"] = { 8, 5, 37, 783 },
			["Stopfear|shekzeer"] = { 8, 5, 157, 827 },
			["Представьте|flamegor"] = { 7, 6, 12, 939 },
			["Пристилюк|flamegor"] = { 7, 6, 12, 951 },
			["Савона|flamegor"] = { 6, 7, -10, 958 },
			["Сэнжер|flamegor"] = { 5, 8, 33, 866 },
			["Gavno|shekzeer"] = { 11, 1, 18, 706 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 706 },
			["Grâdoxo|shekzeer"] = { 5, 6, 73, 815 },
			["Biggestegoeu|shekzeer"] = { 9, 0, 39, 840 },
			["Ilir|everlook"] = { 6, 3, 6, 886 },
			["Synci|shekzeer"] = { 6, 3, 6, 886 },
			["Cheruz|mirage-raceway"] = { 3, 5, 4, 770 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 706 },
			["Frannkytv|shekzeer"] = { 5, 3, 6, 761 },
			["Jaakùx|shekzeer"] = { 2, 5, 42, 738 },
			["Brazqr|shekzeer"] = { 2, 4, -23, 849 },
			["Rofmagex|mirage-raceway"] = { 2, 4, -33, 848 },
			["Blèsséd|shekzeer"] = { 0, 5, -24, 706 },
			["Brazqrx|shekzeer"] = { 2, 3, -9, 900 },
			["Makkezi|shekzeer"] = { 0, 5, -30, 706 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 706 },
			["Commitment|shekzeer"] = { 1, 3, 0, 798 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 690 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 687 },
			["Rodnichekx|shekzeer"] = { 0, 3, -22, 897 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 526 },
			["Вполпинка|flamegor"] = { 0, 3, -22, 886 },
			["Dkv|garalon"] = { 0, 2, -11, 771 },
			["Madapasaax|shekzeer"] = { 1, 1, -14, 706 },
			["Taillung|shekzeer"] = { 1, 1, -14, 800 },
			["Xúén|shekzeer"] = { 1, 1, 19, 857 },
		},
	},
}

