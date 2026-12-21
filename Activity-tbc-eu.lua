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
	built = 1797839959,
	builtText = "2026-12-21 02:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 459 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 462 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 478 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 452 },
			["Corness|thunderstrike"] = { 14, 12, 15, 624 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 542 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 705 },
			["Dominus|spineshatter"] = { 9, 13, -33, 705 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 512 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 588 },
			["Сократ|anniversary"] = { 10, 8, -47, 600 },
			["Desm|spineshatter"] = { 11, 2, 70, 619 },
			["Mashylya|spineshatter"] = { 11, 2, 103, 618 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 708 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 582 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 525 },
			["Primár|spineshatter"] = { 8, 2, 55, 525 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 618 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 619 },
			["Mblol|spineshatter"] = { 2, 2, -14, 450 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 452 },
			["Brubru|spineshatter"] = { 0, 2, -20, 492 },
			["Lolish|spineshatter"] = { 1, 1, 3, 705 },
			["Mercatore|spineshatter"] = { 0, 2, -22, 697 },
			["Monstertilin|thunderstrike"] = { 2, 0, 22, 705 },
			["Koeter|spineshatter"] = { 1, 0, 8, 581 },
			["Tamár|spineshatter"] = { 1, 0, 9, 581 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 459 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 462 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 478 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 452 },
			["Mblol|spineshatter"] = { 25, 6, 197, 450 },
			["Corness|thunderstrike"] = { 14, 12, 15, 624 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 542 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 705 },
			["Dominus|spineshatter"] = { 9, 13, -33, 705 },
			["Syztem|spineshatter"] = { 18, 4, 92, 792 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 512 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 588 },
			["Сократ|anniversary"] = { 10, 8, -47, 600 },
			["Desm|spineshatter"] = { 11, 6, 9, 619 },
			["Mashylya|spineshatter"] = { 11, 6, 56, 618 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 708 },
			["Bernadotte|thunderstrike"] = { 6, 6, 27, 728 },
			["Monstertilin|thunderstrike"] = { 6, 6, 24, 705 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 582 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 525 },
			["Primár|spineshatter"] = { 8, 2, 55, 525 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 767 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 618 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 619 },
			["Brubru|spineshatter"] = { 2, 4, -30, 492 },
			["Mercatore|spineshatter"] = { 2, 4, -23, 697 },
			["Muttii|spineshatter"] = { 3, 2, -5, 885 },
			["Myrtilles|spineshatter"] = { 3, 2, -28, 1033 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 885 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 452 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 1065 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 1065 },
			["Dexory|spineshatter"] = { 2, 0, 6, 1184 },
			["Lolish|spineshatter"] = { 1, 1, 3, 705 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 833 },
			["Isityou|spineshatter"] = { 0, 1, -8, 1006 },
			["Koeter|spineshatter"] = { 1, 0, 8, 581 },
			["Tamár|spineshatter"] = { 1, 0, 9, 581 },
		},
	},
}

