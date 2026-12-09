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
	built = 1796795958,
	builtText = "2026-12-09 12:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 1, 4, 5, 358 },
			["Daisyqt|spineshatter"] = { 1, 4, 5, 358 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 28, 30, -77, 394 },
			["Lazymann|spineshatter"] = { 28, 30, 0, 394 },
			["Bananagram|spineshatter"] = { 23, 15, 44, 405 },
			["Iogaila|spineshatter"] = { 16, 12, 39, 640 },
			["Hanmeimei|spineshatter"] = { 16, 11, 24, 601 },
			["Trongodx|spineshatter"] = { 16, 11, 45, 599 },
			["Psychapote|spineshatter"] = { 19, 7, -86, 405 },
			["Qusy|spineshatter"] = { 19, 7, 87, 438 },
			["Ellilol|thunderstrike"] = { 14, 6, 119, 585 },
			["Nimmsi|thunderstrike"] = { 10, 10, -120, 517 },
			["Phukkhislife|thunderstrike"] = { 10, 10, -81, 517 },
			["Shadøwsfall|thunderstrike"] = { 14, 6, 119, 611 },
			["Hurtie|spineshatter"] = { 10, 9, 22, 439 },
			["Zanven|spineshatter"] = { 10, 9, 22, 439 },
			["Orcabrina|spineshatter"] = { 7, 10, -11, 415 },
			["Sustanøn|spineshatter"] = { 7, 10, -11, 417 },
			["Jaguár|spineshatter"] = { 9, 4, 55, 405 },
			["Nutcracky|spineshatter"] = { 7, 5, 46, 449 },
			["Zazazazaa|spineshatter"] = { 6, 5, -39, 508 },
			["Rotarepmi|thunderstrike"] = { 8, 2, 55, 577 },
			["Vetó|thunderstrike"] = { 8, 2, 62, 577 },
			["Doko|spineshatter"] = { 5, 4, -5, 619 },
			["Walida|spineshatter"] = { 5, 4, -5, 618 },
			["Weatherboy|spineshatter"] = { 4, 5, -25, 444 },
			["Djznx|thunderstrike"] = { 2, 6, -44, 585 },
			["Maraani|thunderstrike"] = { 2, 6, -51, 585 },
			["Mdmaxlockx|spineshatter"] = { 4, 4, 17, 664 },
			["Mfkaxx|spineshatter"] = { 4, 3, 10, 438 },
			["Scratm|spineshatter"] = { 3, 4, -60, 657 },
			["Clivv|spineshatter"] = { 1, 4, 5, 358 },
			["Daisyqt|spineshatter"] = { 1, 4, 5, 358 },
			["Lexingtón|spineshatter"] = { 5, 0, 14, 367 },
			["Tiffins|spineshatter"] = { 5, 0, 14, 369 },
			["Brubru|spineshatter"] = { 1, 3, -28, 443 },
			["Ghossupipper|spineshatter"] = { 2, 2, -22, 585 },
			["Nosoxx|thunderstrike"] = { 1, 3, -29, 629 },
			["Nøstun|spineshatter"] = { 1, 2, -17, 405 },
			["Snupydawg|spineshatter"] = { 1, 2, -5, 564 },
			["Aethèl|spineshatter"] = { 1, 1, -7, 413 },
			["Jokersmoker|thunderstrike"] = { 0, 2, -36, 585 },
			["Skillexe|thunderstrike"] = { 0, 2, -33, 653 },
			["Skullords|spineshatter"] = { 1, 1, -7, 438 },
			["Praysx|spineshatter"] = { 1, 0, 0, 720 },
			["Sonickan|thunderstrike"] = { 0, 1, -17, 585 },
		},
		[3] = {
			["Vemma|spineshatter"] = { 10, 1, 35, 585 },
			["Crabzxtrapzx|spineshatter"] = { 10, 0, 0, 490 },
			["Jaydeenx|spineshatter"] = { 10, 0, 10, 488 },
			["Jinzpri|spineshatter"] = { 10, 0, 65, 489 },
			["Qpidqx|spineshatter"] = { 10, 0, 82, 490 },
			["Scratm|spineshatter"] = { 10, 0, 21, 657 },
			["Tbchypè|spineshatter"] = { 10, 0, 10, 405 },
			["Mdmaxlockx|spineshatter"] = { 5, 0, 22, 664 },
			["Praysx|spineshatter"] = { 5, 0, 25, 720 },
			["Ghossupipper|spineshatter"] = { 0, 1, -22, 553 },
			["Weatherboy|spineshatter"] = { 0, 1, -17, 444 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 36, 39, -111, 394 },
			["Lazymann|spineshatter"] = { 36, 37, 91, 394 },
			["Bananagram|spineshatter"] = { 25, 19, 6, 405 },
			["Iogaila|spineshatter"] = { 17, 13, 35, 640 },
			["Hanmeimei|spineshatter"] = { 16, 11, 24, 601 },
			["Trongodx|spineshatter"] = { 16, 11, 45, 599 },
			["Psychapote|spineshatter"] = { 19, 7, -86, 405 },
			["Qusy|spineshatter"] = { 19, 7, 87, 438 },
			["Ellilol|thunderstrike"] = { 14, 6, 119, 585 },
			["Nimmsi|thunderstrike"] = { 10, 10, -120, 517 },
			["Phukkhislife|thunderstrike"] = { 10, 10, -81, 517 },
			["Shadøwsfall|thunderstrike"] = { 14, 6, 119, 611 },
			["Hurtie|spineshatter"] = { 10, 9, 22, 439 },
			["Zanven|spineshatter"] = { 10, 9, 22, 439 },
			["Orcabrina|spineshatter"] = { 7, 10, -11, 415 },
			["Sustanøn|spineshatter"] = { 7, 10, -11, 417 },
			["Jaguár|spineshatter"] = { 9, 7, 23, 405 },
			["Nutcracky|spineshatter"] = { 7, 7, 32, 449 },
			["Zazazazaa|spineshatter"] = { 6, 5, -39, 508 },
			["Bernadotte|thunderstrike"] = { 7, 3, 71, 765 },
			["Doko|spineshatter"] = { 6, 4, 3, 619 },
			["Monstertilin|thunderstrike"] = { 7, 3, 68, 765 },
			["Rotarepmi|thunderstrike"] = { 8, 2, 55, 577 },
			["Vetó|thunderstrike"] = { 8, 2, 62, 577 },
			["Walida|spineshatter"] = { 6, 4, 3, 618 },
			["Weatherboy|spineshatter"] = { 4, 6, -35, 444 },
			["Brubru|spineshatter"] = { 1, 7, -58, 443 },
			["Djznx|thunderstrike"] = { 2, 6, -44, 585 },
			["Maraani|thunderstrike"] = { 2, 6, -51, 585 },
			["Mdmaxlockx|spineshatter"] = { 4, 4, 17, 664 },
			["Mfkaxx|spineshatter"] = { 4, 3, 10, 438 },
			["Scratm|spineshatter"] = { 3, 4, -60, 657 },
			["Stupidänimal|spineshatter"] = { 5, 2, -39, 765 },
			["Tìes|spineshatter"] = { 5, 2, -7, 875 },
			["Träkniv|spineshatter"] = { 6, 1, 41, 883 },
			["Vemma|spineshatter"] = { 6, 1, 52, 912 },
			["Chevchenko|thunderstrike"] = { 3, 2, -10, 742 },
			["Clivv|spineshatter"] = { 1, 4, 5, 358 },
			["Daisyqt|spineshatter"] = { 1, 4, 5, 358 },
			["Jokersmoker|thunderstrike"] = { 3, 2, -11, 585 },
			["Lexingtón|spineshatter"] = { 5, 0, 14, 367 },
			["Tiffins|spineshatter"] = { 5, 0, 14, 369 },
			["Ghossupipper|spineshatter"] = { 2, 2, -22, 585 },
			["Nosoxx|thunderstrike"] = { 1, 3, -29, 629 },
			["Nøstun|spineshatter"] = { 1, 2, -17, 405 },
			["Saptain|spineshatter"] = { 0, 3, -29, 795 },
			["Snupydawg|spineshatter"] = { 1, 2, -5, 564 },
			["Aethèl|spineshatter"] = { 1, 1, -7, 413 },
			["Skillexe|thunderstrike"] = { 0, 2, -33, 653 },
			["Skullords|spineshatter"] = { 1, 1, -7, 438 },
			["Praysx|spineshatter"] = { 1, 0, 0, 720 },
			["Sonickan|thunderstrike"] = { 0, 1, -17, 585 },
		},
		[3] = {
			["Vemma|spineshatter"] = { 10, 1, 35, 585 },
			["Crabzxtrapzx|spineshatter"] = { 10, 0, 0, 490 },
			["Ilushqáswd|spineshatter"] = { 10, 0, 44, 727 },
			["Jaydeenx|spineshatter"] = { 10, 0, 10, 488 },
			["Jinzpri|spineshatter"] = { 10, 0, 65, 489 },
			["Mdmaxlockx|spineshatter"] = { 10, 0, 38, 664 },
			["Praysx|spineshatter"] = { 10, 0, 49, 720 },
			["Qpidqx|spineshatter"] = { 10, 0, 82, 490 },
			["Scratm|spineshatter"] = { 10, 0, 21, 657 },
			["Tbchypè|spineshatter"] = { 10, 0, 10, 405 },
			["Ghossupipper|spineshatter"] = { 0, 1, -22, 553 },
			["Weatherboy|spineshatter"] = { 0, 1, -17, 444 },
		},
	},
}

