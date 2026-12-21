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
	built = 1797847156,
	builtText = "2026-12-21 04:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 22, 16, 42, 579 },
			["Daisyqt|spineshatter"] = { 22, 16, 42, 582 },
			["Orcabrina|spineshatter"] = { 20, 17, 55, 598 },
			["Sustanøn|spineshatter"] = { 20, 17, 55, 572 },
			["Sonickan|thunderstrike"] = { 5, 12, -81, 632 },
			["Пиноккио|anniversary"] = { 9, 7, -37, 708 },
			["Сократ|anniversary"] = { 9, 7, -37, 720 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 702 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 645 },
			["Primár|spineshatter"] = { 8, 2, 55, 645 },
			["Grimroll|thunderstrike"] = { 3, 5, -22, 662 },
			["Mblol|spineshatter"] = { 2, 2, -14, 570 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 572 },
			["Brubru|spineshatter"] = { 0, 2, -20, 612 },
			["Koeter|spineshatter"] = { 1, 0, 8, 701 },
			["Tamár|spineshatter"] = { 1, 0, 9, 701 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 579 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 582 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 598 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 572 },
			["Mblol|spineshatter"] = { 25, 6, 197, 570 },
			["Corness|thunderstrike"] = { 14, 12, 15, 743 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 662 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 825 },
			["Dominus|spineshatter"] = { 9, 13, -33, 825 },
			["Syztem|spineshatter"] = { 18, 4, 92, 912 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 632 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 708 },
			["Сократ|anniversary"] = { 10, 8, -47, 720 },
			["Desm|spineshatter"] = { 11, 6, 9, 739 },
			["Mashylya|spineshatter"] = { 11, 6, 56, 738 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 828 },
			["Bernadotte|thunderstrike"] = { 6, 6, 27, 848 },
			["Monstertilin|thunderstrike"] = { 6, 6, 24, 825 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 702 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 645 },
			["Primár|spineshatter"] = { 8, 2, 55, 645 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 887 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 738 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 739 },
			["Brubru|spineshatter"] = { 2, 4, -30, 612 },
			["Mercatore|spineshatter"] = { 2, 4, -23, 817 },
			["Muttii|spineshatter"] = { 3, 2, -5, 1005 },
			["Myrtilles|spineshatter"] = { 3, 2, -28, 1153 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 1005 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 572 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 1185 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 1185 },
			["Dexory|spineshatter"] = { 2, 0, 6, 1304 },
			["Lolish|spineshatter"] = { 1, 1, 3, 825 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 953 },
			["Isityou|spineshatter"] = { 0, 1, -8, 1126 },
			["Koeter|spineshatter"] = { 1, 0, 8, 701 },
			["Tamár|spineshatter"] = { 1, 0, 9, 701 },
		},
	},
}

