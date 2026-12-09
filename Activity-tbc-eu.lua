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
	built = 1796803156,
	builtText = "2026-12-09 02:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lazymann|spineshatter"] = { 28, 30, 0, 514 },
			["Carrÿ|spineshatter"] = { 16, 24, -138, 514 },
			["Trongodx|spineshatter"] = { 16, 11, 45, 719 },
			["Psychapote|spineshatter"] = { 19, 7, -86, 525 },
			["Qusy|spineshatter"] = { 19, 7, 87, 558 },
			["Nimmsi|thunderstrike"] = { 10, 10, -120, 637 },
			["Phukkhislife|thunderstrike"] = { 10, 10, -81, 637 },
			["Hurtie|spineshatter"] = { 10, 9, 22, 559 },
			["Zanven|spineshatter"] = { 10, 9, 22, 559 },
			["Orcabrina|spineshatter"] = { 7, 10, -11, 535 },
			["Sustanøn|spineshatter"] = { 7, 10, -11, 537 },
			["Nutcracky|spineshatter"] = { 7, 5, 46, 569 },
			["Zazazazaa|spineshatter"] = { 6, 5, -39, 628 },
			["Rotarepmi|thunderstrike"] = { 8, 2, 55, 697 },
			["Vetó|thunderstrike"] = { 8, 2, 62, 697 },
			["Weatherboy|spineshatter"] = { 4, 5, -25, 564 },
			["Djznx|thunderstrike"] = { 2, 6, -44, 705 },
			["Maraani|thunderstrike"] = { 2, 6, -51, 705 },
			["Mfkaxx|spineshatter"] = { 4, 3, 10, 558 },
			["Bananagram|spineshatter"] = { 5, 1, 50, 525 },
			["Jaguár|spineshatter"] = { 5, 1, 48, 525 },
			["Clivv|spineshatter"] = { 1, 4, 5, 478 },
			["Daisyqt|spineshatter"] = { 1, 4, 5, 478 },
			["Lexingtón|spineshatter"] = { 5, 0, 14, 487 },
			["Tiffins|spineshatter"] = { 5, 0, 14, 488 },
			["Brubru|spineshatter"] = { 1, 3, -28, 563 },
			["Ghossupipper|spineshatter"] = { 2, 2, -22, 705 },
			["Nøstun|spineshatter"] = { 1, 2, -17, 525 },
			["Snupydawg|spineshatter"] = { 1, 2, -5, 684 },
			["Aethèl|spineshatter"] = { 1, 1, -7, 533 },
			["Jokersmoker|thunderstrike"] = { 0, 2, -36, 705 },
			["Skullords|spineshatter"] = { 1, 1, -7, 558 },
			["Ellilol|thunderstrike"] = { 1, 0, 15, 705 },
			["Sonickan|thunderstrike"] = { 0, 1, -17, 705 },
		},
		[3] = {
			["Vemma|spineshatter"] = { 10, 1, 35, 705 },
			["Crabzxtrapzx|spineshatter"] = { 10, 0, 0, 610 },
			["Jaydeenx|spineshatter"] = { 10, 0, 10, 608 },
			["Jinzpri|spineshatter"] = { 10, 0, 65, 609 },
			["Qpidqx|spineshatter"] = { 10, 0, 82, 610 },
			["Tbchypè|spineshatter"] = { 10, 0, 10, 525 },
			["Ghossupipper|spineshatter"] = { 0, 1, -22, 673 },
			["Weatherboy|spineshatter"] = { 0, 1, -17, 564 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 36, 39, -111, 514 },
			["Lazymann|spineshatter"] = { 36, 37, 91, 514 },
			["Bananagram|spineshatter"] = { 25, 19, 6, 525 },
			["Iogaila|spineshatter"] = { 17, 13, 35, 760 },
			["Hanmeimei|spineshatter"] = { 16, 11, 24, 721 },
			["Trongodx|spineshatter"] = { 16, 11, 45, 719 },
			["Psychapote|spineshatter"] = { 19, 7, -86, 525 },
			["Qusy|spineshatter"] = { 19, 7, 87, 558 },
			["Ellilol|thunderstrike"] = { 14, 6, 119, 705 },
			["Nimmsi|thunderstrike"] = { 10, 10, -120, 637 },
			["Phukkhislife|thunderstrike"] = { 10, 10, -81, 637 },
			["Shadøwsfall|thunderstrike"] = { 14, 6, 119, 730 },
			["Hurtie|spineshatter"] = { 10, 9, 22, 559 },
			["Zanven|spineshatter"] = { 10, 9, 22, 559 },
			["Orcabrina|spineshatter"] = { 7, 10, -11, 535 },
			["Sustanøn|spineshatter"] = { 7, 10, -11, 537 },
			["Jaguár|spineshatter"] = { 9, 7, 23, 525 },
			["Nutcracky|spineshatter"] = { 7, 7, 32, 569 },
			["Zazazazaa|spineshatter"] = { 6, 5, -39, 628 },
			["Bernadotte|thunderstrike"] = { 7, 3, 71, 885 },
			["Doko|spineshatter"] = { 6, 4, 3, 739 },
			["Monstertilin|thunderstrike"] = { 7, 3, 68, 885 },
			["Rotarepmi|thunderstrike"] = { 8, 2, 55, 697 },
			["Vetó|thunderstrike"] = { 8, 2, 62, 697 },
			["Walida|spineshatter"] = { 6, 4, 3, 738 },
			["Weatherboy|spineshatter"] = { 4, 6, -35, 564 },
			["Brubru|spineshatter"] = { 1, 7, -58, 563 },
			["Djznx|thunderstrike"] = { 2, 6, -44, 705 },
			["Maraani|thunderstrike"] = { 2, 6, -51, 705 },
			["Mdmaxlockx|spineshatter"] = { 4, 4, 17, 784 },
			["Mfkaxx|spineshatter"] = { 4, 3, 10, 558 },
			["Scratm|spineshatter"] = { 3, 4, -60, 777 },
			["Stupidänimal|spineshatter"] = { 5, 2, -39, 885 },
			["Tìes|spineshatter"] = { 5, 2, -7, 995 },
			["Träkniv|spineshatter"] = { 6, 1, 41, 1003 },
			["Vemma|spineshatter"] = { 6, 1, 52, 1032 },
			["Chevchenko|thunderstrike"] = { 3, 2, -10, 862 },
			["Clivv|spineshatter"] = { 1, 4, 5, 478 },
			["Daisyqt|spineshatter"] = { 1, 4, 5, 478 },
			["Jokersmoker|thunderstrike"] = { 3, 2, -11, 705 },
			["Lexingtón|spineshatter"] = { 5, 0, 14, 487 },
			["Tiffins|spineshatter"] = { 5, 0, 14, 488 },
			["Ghossupipper|spineshatter"] = { 2, 2, -22, 705 },
			["Nosoxx|thunderstrike"] = { 1, 3, -29, 749 },
			["Nøstun|spineshatter"] = { 1, 2, -17, 525 },
			["Saptain|spineshatter"] = { 0, 3, -29, 915 },
			["Snupydawg|spineshatter"] = { 1, 2, -5, 684 },
			["Aethèl|spineshatter"] = { 1, 1, -7, 533 },
			["Skillexe|thunderstrike"] = { 0, 2, -33, 773 },
			["Skullords|spineshatter"] = { 1, 1, -7, 558 },
			["Praysx|spineshatter"] = { 1, 0, 0, 840 },
			["Sonickan|thunderstrike"] = { 0, 1, -17, 705 },
		},
		[3] = {
			["Vemma|spineshatter"] = { 10, 1, 35, 705 },
			["Crabzxtrapzx|spineshatter"] = { 10, 0, 0, 610 },
			["Ilushqáswd|spineshatter"] = { 10, 0, 44, 846 },
			["Jaydeenx|spineshatter"] = { 10, 0, 10, 608 },
			["Jinzpri|spineshatter"] = { 10, 0, 65, 609 },
			["Mdmaxlockx|spineshatter"] = { 10, 0, 38, 784 },
			["Praysx|spineshatter"] = { 10, 0, 49, 840 },
			["Qpidqx|spineshatter"] = { 10, 0, 82, 610 },
			["Scratm|spineshatter"] = { 10, 0, 21, 777 },
			["Tbchypè|spineshatter"] = { 10, 0, 10, 525 },
			["Ghossupipper|spineshatter"] = { 0, 1, -22, 673 },
			["Weatherboy|spineshatter"] = { 0, 1, -17, 564 },
		},
	},
}

