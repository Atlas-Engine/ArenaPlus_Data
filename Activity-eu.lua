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
	built = 1797843622,
	builtText = "2026-12-21 04:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mythrugun|garalon"] = { 6, 7, 6, 665 },
			["Tsukuyommi|garalon"] = { 6, 7, 6, 683 },
			["Kream|shekzeer"] = { 5, 7, 12, 586 },
			["Lilrooster|shekzeer"] = { 3, 7, -38, 545 },
			["Santanå|shekzeer"] = { 3, 7, 48, 545 },
			["Commitment|shekzeer"] = { 2, 6, -31, 667 },
			["Eirh|shekzeer"] = { 4, 3, 75, 669 },
			["Icantrap|shekzeer"] = { 3, 4, 7, 687 },
			["Jáakux|shekzeer"] = { 3, 4, -17, 480 },
			["Klasjohan|shekzeer"] = { 5, 2, 34, 716 },
			["Thepríest|mirage-raceway"] = { 3, 4, -6, 570 },
			["Backtobsns|norushen"] = { 6, 0, 142, 586 },
			["Jeffkaplan|shekzeer"] = { 6, 0, 113, 622 },
			["Bozzclqwnx|shekzeer"] = { 3, 2, -3, 707 },
			["Ivonsa|garalon"] = { 3, 2, 1, 706 },
			["Rv|shekzeer"] = { 2, 3, 12, 631 },
			["Gavno|shekzeer"] = { 4, 0, 4, 462 },
			["Jakamoto|shekzeer"] = { 2, 2, -12, 664 },
			["Madaurmada|shekzeer"] = { 2, 2, -18, 586 },
			["ßonnießlue|shekzeer"] = { 3, 1, 3, 462 },
			["Tilirao|mirage-raceway"] = { 0, 4, -21, 586 },
			["Hayvanqt|shekzeer"] = { 1, 2, 10, 604 },
			["Revenânt|shekzeer"] = { 0, 2, 0, 586 },
			["Cuñadita|garalon"] = { 0, 1, -3, 586 },
			["Ilir|everlook"] = { 0, 1, -13, 586 },
			["Omglolno|shekzeer"] = { 0, 1, -13, 716 },
			["Sînîster|shekzeer"] = { 0, 1, 0, 586 },
			["Straviouse|hoptallus"] = { 0, 1, -14, 704 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mythrugun|garalon"] = { 8, 16, -26, 665 },
			["Tsukuyommi|garalon"] = { 8, 16, -26, 683 },
			["Santanå|shekzeer"] = { 11, 12, 163, 545 },
			["Rodnichek|shekzeer"] = { 5, 15, 5, 766 },
			["Vezir|shekzeer"] = { 4, 12, -32, 845 },
			["Kream|shekzeer"] = { 6, 7, 24, 586 },
			["Alesant|shekzeer"] = { 9, 2, 99, 876 },
			["Ilir|everlook"] = { 5, 6, -34, 586 },
			["Synci|shekzeer"] = { 5, 6, -34, 759 },
			["Brazqrx|shekzeer"] = { 8, 2, 72, 722 },
			["Fünfgizelp|everlook"] = { 7, 3, 117, 875 },
			["Lilrooster|shekzeer"] = { 3, 7, -38, 545 },
			["Premanchan|everlook"] = { 5, 5, 47, 920 },
			["Zabir|everlook"] = { 5, 5, 22, 920 },
			["Cavitonnee|everlook"] = { 6, 3, -12, 739 },
			["Fiftyzen|everlook"] = { 6, 3, -12, 742 },
			["Srtx|shekzeer"] = { 9, 0, 54, 732 },
			["Commitment|shekzeer"] = { 2, 6, -31, 667 },
			["Савона|flamegor"] = { 2, 6, -7, 766 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -3, 735 },
			["Eirh|shekzeer"] = { 4, 3, 75, 669 },
			["Icantrap|shekzeer"] = { 3, 4, 7, 687 },
			["Jáakux|shekzeer"] = { 3, 4, -17, 480 },
			["Klasjohan|shekzeer"] = { 5, 2, 34, 716 },
			["Omglolno|shekzeer"] = { 5, 2, 34, 716 },
			["Thepríest|mirage-raceway"] = { 3, 4, -6, 570 },
			["Backtobsns|norushen"] = { 6, 0, 142, 586 },
			["Doublecheese|shekzeer"] = { 4, 2, 31, 721 },
			["Hoglx|shekzeer"] = { 4, 2, 39, 766 },
			["Jeffkaplan|shekzeer"] = { 6, 0, 113, 622 },
			["Moontaro|shekzeer"] = { 4, 2, 39, 766 },
			["Bozzclqwnx|shekzeer"] = { 3, 2, -3, 707 },
			["Ivonsa|garalon"] = { 3, 2, 1, 706 },
			["Rv|shekzeer"] = { 2, 3, 12, 631 },
			["Gavno|shekzeer"] = { 4, 0, 4, 462 },
			["Jâckywhâcky|shekzeer"] = { 4, 0, 11, 959 },
			["Jakamoto|shekzeer"] = { 2, 2, -12, 664 },
			["Madaurmada|shekzeer"] = { 2, 2, -18, 586 },
			["ßonnießlue|shekzeer"] = { 3, 1, 3, 462 },
			["Sugarbear|shekzeer"] = { 4, 0, 38, 770 },
			["Tilirao|mirage-raceway"] = { 0, 4, -21, 586 },
			["Albatrowss|shekzeer"] = { 1, 2, -33, 992 },
			["Hayvanqt|shekzeer"] = { 1, 2, 10, 604 },
			["Sírpressheal|auberdine"] = { 2, 1, 18, 758 },
			["Hapless|everlook"] = { 1, 1, 1, 770 },
			["Revenânt|shekzeer"] = { 0, 2, 0, 586 },
			["Набрудершафт|flamegor"] = { 0, 2, 0, 1023 },
			["Conservé|shekzeer"] = { 1, 0, 18, 1007 },
			["Cuñadita|garalon"] = { 0, 1, -3, 586 },
			["Deepfull|shekzeer"] = { 1, 0, 12, 759 },
			["Ludiwig|shekzeer"] = { 0, 1, -3, 981 },
			["Luluberg|shekzeer"] = { 0, 1, -3, 981 },
			["Sînîster|shekzeer"] = { 0, 1, 0, 586 },
			["Straviouse|hoptallus"] = { 0, 1, -14, 704 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 1029 },
		},
	},
}

