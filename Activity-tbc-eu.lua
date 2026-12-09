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
	built = 1796799562,
	builtText = "2026-12-09 01:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 28, 30, -77, 454 },
			["Lazymann|spineshatter"] = { 28, 30, 0, 454 },
			["Bananagram|spineshatter"] = { 23, 15, 44, 465 },
			["Iogaila|spineshatter"] = { 16, 12, 39, 700 },
			["Hanmeimei|spineshatter"] = { 16, 11, 24, 662 },
			["Trongodx|spineshatter"] = { 16, 11, 45, 659 },
			["Psychapote|spineshatter"] = { 19, 7, -86, 465 },
			["Qusy|spineshatter"] = { 19, 7, 87, 498 },
			["Nimmsi|thunderstrike"] = { 10, 10, -120, 577 },
			["Phukkhislife|thunderstrike"] = { 10, 10, -81, 577 },
			["Shadøwsfall|thunderstrike"] = { 14, 6, 119, 671 },
			["Hurtie|spineshatter"] = { 10, 9, 22, 499 },
			["Zanven|spineshatter"] = { 10, 9, 22, 499 },
			["Orcabrina|spineshatter"] = { 7, 10, -11, 475 },
			["Sustanøn|spineshatter"] = { 7, 10, -11, 477 },
			["Jaguár|spineshatter"] = { 9, 4, 55, 465 },
			["Nutcracky|spineshatter"] = { 7, 5, 46, 509 },
			["Zazazazaa|spineshatter"] = { 6, 5, -39, 568 },
			["Rotarepmi|thunderstrike"] = { 8, 2, 55, 637 },
			["Vetó|thunderstrike"] = { 8, 2, 62, 637 },
			["Weatherboy|spineshatter"] = { 4, 5, -25, 504 },
			["Djznx|thunderstrike"] = { 2, 6, -44, 645 },
			["Ellilol|thunderstrike"] = { 6, 2, 62, 645 },
			["Maraani|thunderstrike"] = { 2, 6, -51, 645 },
			["Mfkaxx|spineshatter"] = { 4, 3, 10, 498 },
			["Scratm|spineshatter"] = { 3, 4, -60, 717 },
			["Clivv|spineshatter"] = { 1, 4, 5, 418 },
			["Daisyqt|spineshatter"] = { 1, 4, 5, 418 },
			["Doko|spineshatter"] = { 3, 2, 8, 679 },
			["Lexingtón|spineshatter"] = { 5, 0, 14, 427 },
			["Tiffins|spineshatter"] = { 5, 0, 14, 429 },
			["Walida|spineshatter"] = { 3, 2, 8, 678 },
			["Brubru|spineshatter"] = { 1, 3, -28, 504 },
			["Ghossupipper|spineshatter"] = { 2, 2, -22, 645 },
			["Nosoxx|thunderstrike"] = { 1, 3, -29, 689 },
			["Nøstun|spineshatter"] = { 1, 2, -17, 465 },
			["Snupydawg|spineshatter"] = { 1, 2, -5, 624 },
			["Aethèl|spineshatter"] = { 1, 1, -7, 473 },
			["Jokersmoker|thunderstrike"] = { 0, 2, -36, 645 },
			["Skillexe|thunderstrike"] = { 0, 2, -33, 713 },
			["Skullords|spineshatter"] = { 1, 1, -7, 498 },
			["Sonickan|thunderstrike"] = { 0, 1, -17, 645 },
		},
		[3] = {
			["Vemma|spineshatter"] = { 10, 1, 35, 645 },
			["Crabzxtrapzx|spineshatter"] = { 10, 0, 0, 550 },
			["Jaydeenx|spineshatter"] = { 10, 0, 10, 549 },
			["Jinzpri|spineshatter"] = { 10, 0, 65, 549 },
			["Qpidqx|spineshatter"] = { 10, 0, 82, 550 },
			["Scratm|spineshatter"] = { 10, 0, 21, 717 },
			["Tbchypè|spineshatter"] = { 10, 0, 10, 465 },
			["Ghossupipper|spineshatter"] = { 0, 1, -22, 613 },
			["Weatherboy|spineshatter"] = { 0, 1, -17, 504 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 36, 39, -111, 454 },
			["Lazymann|spineshatter"] = { 36, 37, 91, 454 },
			["Bananagram|spineshatter"] = { 25, 19, 6, 465 },
			["Iogaila|spineshatter"] = { 17, 13, 35, 700 },
			["Hanmeimei|spineshatter"] = { 16, 11, 24, 662 },
			["Trongodx|spineshatter"] = { 16, 11, 45, 659 },
			["Psychapote|spineshatter"] = { 19, 7, -86, 465 },
			["Qusy|spineshatter"] = { 19, 7, 87, 498 },
			["Ellilol|thunderstrike"] = { 14, 6, 119, 645 },
			["Nimmsi|thunderstrike"] = { 10, 10, -120, 577 },
			["Phukkhislife|thunderstrike"] = { 10, 10, -81, 577 },
			["Shadøwsfall|thunderstrike"] = { 14, 6, 119, 671 },
			["Hurtie|spineshatter"] = { 10, 9, 22, 499 },
			["Zanven|spineshatter"] = { 10, 9, 22, 499 },
			["Orcabrina|spineshatter"] = { 7, 10, -11, 475 },
			["Sustanøn|spineshatter"] = { 7, 10, -11, 477 },
			["Jaguár|spineshatter"] = { 9, 7, 23, 465 },
			["Nutcracky|spineshatter"] = { 7, 7, 32, 509 },
			["Zazazazaa|spineshatter"] = { 6, 5, -39, 568 },
			["Bernadotte|thunderstrike"] = { 7, 3, 71, 825 },
			["Doko|spineshatter"] = { 6, 4, 3, 679 },
			["Monstertilin|thunderstrike"] = { 7, 3, 68, 825 },
			["Rotarepmi|thunderstrike"] = { 8, 2, 55, 637 },
			["Vetó|thunderstrike"] = { 8, 2, 62, 637 },
			["Walida|spineshatter"] = { 6, 4, 3, 678 },
			["Weatherboy|spineshatter"] = { 4, 6, -35, 504 },
			["Brubru|spineshatter"] = { 1, 7, -58, 504 },
			["Djznx|thunderstrike"] = { 2, 6, -44, 645 },
			["Maraani|thunderstrike"] = { 2, 6, -51, 645 },
			["Mdmaxlockx|spineshatter"] = { 4, 4, 17, 724 },
			["Mfkaxx|spineshatter"] = { 4, 3, 10, 498 },
			["Scratm|spineshatter"] = { 3, 4, -60, 717 },
			["Stupidänimal|spineshatter"] = { 5, 2, -39, 825 },
			["Tìes|spineshatter"] = { 5, 2, -7, 935 },
			["Träkniv|spineshatter"] = { 6, 1, 41, 943 },
			["Vemma|spineshatter"] = { 6, 1, 52, 972 },
			["Chevchenko|thunderstrike"] = { 3, 2, -10, 802 },
			["Clivv|spineshatter"] = { 1, 4, 5, 418 },
			["Daisyqt|spineshatter"] = { 1, 4, 5, 418 },
			["Jokersmoker|thunderstrike"] = { 3, 2, -11, 645 },
			["Lexingtón|spineshatter"] = { 5, 0, 14, 427 },
			["Tiffins|spineshatter"] = { 5, 0, 14, 429 },
			["Ghossupipper|spineshatter"] = { 2, 2, -22, 645 },
			["Nosoxx|thunderstrike"] = { 1, 3, -29, 689 },
			["Nøstun|spineshatter"] = { 1, 2, -17, 465 },
			["Saptain|spineshatter"] = { 0, 3, -29, 855 },
			["Snupydawg|spineshatter"] = { 1, 2, -5, 624 },
			["Aethèl|spineshatter"] = { 1, 1, -7, 473 },
			["Skillexe|thunderstrike"] = { 0, 2, -33, 713 },
			["Skullords|spineshatter"] = { 1, 1, -7, 498 },
			["Praysx|spineshatter"] = { 1, 0, 0, 780 },
			["Sonickan|thunderstrike"] = { 0, 1, -17, 645 },
		},
		[3] = {
			["Vemma|spineshatter"] = { 10, 1, 35, 645 },
			["Crabzxtrapzx|spineshatter"] = { 10, 0, 0, 550 },
			["Ilushqáswd|spineshatter"] = { 10, 0, 44, 787 },
			["Jaydeenx|spineshatter"] = { 10, 0, 10, 549 },
			["Jinzpri|spineshatter"] = { 10, 0, 65, 549 },
			["Mdmaxlockx|spineshatter"] = { 10, 0, 38, 724 },
			["Praysx|spineshatter"] = { 10, 0, 49, 780 },
			["Qpidqx|spineshatter"] = { 10, 0, 82, 550 },
			["Scratm|spineshatter"] = { 10, 0, 21, 717 },
			["Tbchypè|spineshatter"] = { 10, 0, 10, 465 },
			["Ghossupipper|spineshatter"] = { 0, 1, -22, 613 },
			["Weatherboy|spineshatter"] = { 0, 1, -17, 504 },
		},
	},
}

