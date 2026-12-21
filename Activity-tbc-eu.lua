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
	built = 1797836357,
	builtText = "2026-12-21 01:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 399 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 402 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 418 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 392 },
			["Corness|thunderstrike"] = { 14, 12, 15, 563 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 482 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 645 },
			["Dominus|spineshatter"] = { 9, 13, -33, 645 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 452 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 528 },
			["Сократ|anniversary"] = { 10, 8, -47, 540 },
			["Mblol|spineshatter"] = { 12, 5, 45, 390 },
			["Desm|spineshatter"] = { 11, 2, 70, 559 },
			["Mashylya|spineshatter"] = { 11, 2, 103, 558 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 648 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 522 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 465 },
			["Primár|spineshatter"] = { 8, 2, 55, 465 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 707 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 558 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 559 },
			["Brubru|spineshatter"] = { 2, 3, -21, 432 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 392 },
			["Bernadotte|thunderstrike"] = { 2, 0, 23, 668 },
			["Lolish|spineshatter"] = { 1, 1, 3, 645 },
			["Mercatore|spineshatter"] = { 0, 2, -22, 637 },
			["Monstertilin|thunderstrike"] = { 2, 0, 22, 645 },
			["Koeter|spineshatter"] = { 1, 0, 8, 521 },
			["Tamár|spineshatter"] = { 1, 0, 9, 521 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 399 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 402 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 418 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 392 },
			["Mblol|spineshatter"] = { 25, 6, 197, 390 },
			["Corness|thunderstrike"] = { 14, 12, 15, 563 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 482 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 645 },
			["Dominus|spineshatter"] = { 9, 13, -33, 645 },
			["Syztem|spineshatter"] = { 18, 4, 92, 732 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 452 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 528 },
			["Сократ|anniversary"] = { 10, 8, -47, 540 },
			["Desm|spineshatter"] = { 11, 6, 9, 559 },
			["Mashylya|spineshatter"] = { 11, 6, 56, 558 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 648 },
			["Bernadotte|thunderstrike"] = { 6, 6, 27, 668 },
			["Monstertilin|thunderstrike"] = { 6, 6, 24, 645 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 522 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 465 },
			["Primár|spineshatter"] = { 8, 2, 55, 465 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 707 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 558 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 559 },
			["Brubru|spineshatter"] = { 2, 4, -30, 432 },
			["Mercatore|spineshatter"] = { 2, 4, -23, 637 },
			["Muttii|spineshatter"] = { 3, 2, -5, 825 },
			["Myrtilles|spineshatter"] = { 3, 2, -28, 973 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 825 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 392 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 1005 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 1005 },
			["Dexory|spineshatter"] = { 2, 0, 6, 1124 },
			["Lolish|spineshatter"] = { 1, 1, 3, 645 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 773 },
			["Isityou|spineshatter"] = { 0, 1, -8, 946 },
			["Koeter|spineshatter"] = { 1, 0, 8, 521 },
			["Tamár|spineshatter"] = { 1, 0, 9, 521 },
		},
	},
}

