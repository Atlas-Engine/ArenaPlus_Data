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

ns.ACTIVITY_BY_REGION["tbc-eu"] = {
	built = 1797850757,
	builtText = "2026-12-21 05:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 22, 16, 42, 639 },
			["Daisyqt|spineshatter"] = { 22, 16, 42, 642 },
			["Orcabrina|spineshatter"] = { 20, 17, 55, 658 },
			["Sustanøn|spineshatter"] = { 20, 17, 55, 632 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 705 },
			["Primár|spineshatter"] = { 8, 2, 55, 705 },
			["Sonickan|thunderstrike"] = { 1, 6, -43, 692 },
			["Mblol|spineshatter"] = { 2, 2, -14, 630 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 632 },
			["Brubru|spineshatter"] = { 0, 2, -20, 672 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 639 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 642 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 658 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 632 },
			["Mblol|spineshatter"] = { 25, 6, 197, 630 },
			["Corness|thunderstrike"] = { 14, 12, 15, 803 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 722 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 885 },
			["Dominus|spineshatter"] = { 9, 13, -33, 885 },
			["Syztem|spineshatter"] = { 18, 4, 92, 972 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 692 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 768 },
			["Сократ|anniversary"] = { 10, 8, -47, 780 },
			["Desm|spineshatter"] = { 11, 6, 9, 799 },
			["Mashylya|spineshatter"] = { 11, 6, 56, 798 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 888 },
			["Bernadotte|thunderstrike"] = { 6, 6, 27, 908 },
			["Monstertilin|thunderstrike"] = { 6, 6, 24, 885 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 762 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 705 },
			["Primár|spineshatter"] = { 8, 2, 55, 705 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 947 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 798 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 799 },
			["Brubru|spineshatter"] = { 2, 4, -30, 672 },
			["Mercatore|spineshatter"] = { 2, 4, -23, 877 },
			["Muttii|spineshatter"] = { 3, 2, -5, 1065 },
			["Myrtilles|spineshatter"] = { 3, 2, -28, 1213 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 1065 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 632 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 1245 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 1245 },
			["Dexory|spineshatter"] = { 2, 0, 6, 1364 },
			["Lolish|spineshatter"] = { 1, 1, 3, 885 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 1013 },
			["Isityou|spineshatter"] = { 0, 1, -8, 1186 },
			["Koeter|spineshatter"] = { 1, 0, 8, 761 },
			["Tamár|spineshatter"] = { 1, 0, 9, 761 },
		},
	},
}

