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
	built = 1797829158,
	builtText = "2026-12-20 11:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 22, 16, 42, 279 },
			["Daisyqt|spineshatter"] = { 22, 16, 42, 282 },
			["Orcabrina|spineshatter"] = { 20, 17, 55, 298 },
			["Sustanøn|spineshatter"] = { 20, 17, 55, 272 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 345 },
			["Primár|spineshatter"] = { 8, 2, 55, 345 },
			["Sonickan|thunderstrike"] = { 1, 6, -43, 332 },
			["Mblol|spineshatter"] = { 2, 2, -14, 270 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 272 },
			["Brubru|spineshatter"] = { 0, 2, -20, 312 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 279 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 282 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 298 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 272 },
			["Mblol|spineshatter"] = { 25, 6, 197, 270 },
			["Corness|thunderstrike"] = { 14, 12, 15, 443 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 362 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 525 },
			["Dominus|spineshatter"] = { 9, 13, -33, 525 },
			["Syztem|spineshatter"] = { 18, 4, 92, 612 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 332 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 408 },
			["Сократ|anniversary"] = { 10, 8, -47, 420 },
			["Desm|spineshatter"] = { 11, 6, 9, 439 },
			["Mashylya|spineshatter"] = { 11, 6, 56, 438 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 528 },
			["Bernadotte|thunderstrike"] = { 6, 6, 27, 548 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 402 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 345 },
			["Primár|spineshatter"] = { 8, 2, 55, 345 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 587 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 438 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 439 },
			["Brubru|spineshatter"] = { 2, 4, -30, 312 },
			["Muttii|spineshatter"] = { 3, 2, -5, 705 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 705 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 272 },
			["Lolish|spineshatter"] = { 1, 1, 3, 525 },
			["Mercatore|spineshatter"] = { 0, 2, -22, 517 },
			["Monstertilin|thunderstrike"] = { 2, 0, 22, 525 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 653 },
			["Koeter|spineshatter"] = { 1, 0, 8, 401 },
			["Tamár|spineshatter"] = { 1, 0, 9, 401 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 279 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 282 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 298 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 272 },
			["Mblol|spineshatter"] = { 25, 6, 197, 270 },
			["Corness|thunderstrike"] = { 14, 12, 15, 443 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 362 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 525 },
			["Dominus|spineshatter"] = { 9, 13, -33, 525 },
			["Syztem|spineshatter"] = { 18, 4, 92, 612 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 332 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 408 },
			["Сократ|anniversary"] = { 10, 8, -47, 420 },
			["Desm|spineshatter"] = { 11, 6, 9, 439 },
			["Mashylya|spineshatter"] = { 11, 6, 56, 438 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 528 },
			["Bernadotte|thunderstrike"] = { 6, 6, 27, 548 },
			["Monstertilin|thunderstrike"] = { 6, 6, 24, 525 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 402 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 345 },
			["Primár|spineshatter"] = { 8, 2, 55, 345 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 587 },
			["Brubru|spineshatter"] = { 2, 6, -71, 312 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 438 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 439 },
			["Mercatore|spineshatter"] = { 2, 4, -23, 517 },
			["Muttii|spineshatter"] = { 3, 2, -5, 705 },
			["Myrtilles|spineshatter"] = { 3, 2, -28, 853 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 705 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 272 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 885 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 885 },
			["Dexory|spineshatter"] = { 2, 0, 6, 1004 },
			["Lolish|spineshatter"] = { 1, 1, 3, 525 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 653 },
			["Isityou|spineshatter"] = { 0, 1, -8, 826 },
			["Koeter|spineshatter"] = { 1, 0, 8, 401 },
			["Tamár|spineshatter"] = { 1, 0, 9, 401 },
		},
	},
}

