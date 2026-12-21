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
	built = 1797857957,
	builtText = "2026-12-21 07:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 759 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 762 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 778 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 752 },
			["Mblol|spineshatter"] = { 25, 6, 197, 750 },
			["Corness|thunderstrike"] = { 14, 12, 15, 923 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 842 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 1005 },
			["Dominus|spineshatter"] = { 9, 13, -33, 1005 },
			["Syztem|spineshatter"] = { 18, 4, 92, 1092 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 812 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 888 },
			["Сократ|anniversary"] = { 10, 8, -47, 900 },
			["Desm|spineshatter"] = { 11, 6, 9, 919 },
			["Mashylya|spineshatter"] = { 11, 6, 56, 918 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 1008 },
			["Bernadotte|thunderstrike"] = { 6, 6, 27, 1028 },
			["Monstertilin|thunderstrike"] = { 6, 6, 24, 1005 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 882 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 825 },
			["Primár|spineshatter"] = { 8, 2, 55, 825 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 1067 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 918 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 919 },
			["Brubru|spineshatter"] = { 2, 4, -30, 792 },
			["Muttii|spineshatter"] = { 3, 2, -5, 1185 },
			["Myrtilles|spineshatter"] = { 3, 2, -28, 1333 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 1185 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 752 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 1365 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 1365 },
			["Mercatore|spineshatter"] = { 0, 3, -26, 997 },
			["Lolish|spineshatter"] = { 1, 1, 3, 1005 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 1133 },
			["Isityou|spineshatter"] = { 0, 1, -8, 1306 },
			["Koeter|spineshatter"] = { 1, 0, 8, 881 },
			["Tamár|spineshatter"] = { 1, 0, 9, 881 },
		},
	},
}

