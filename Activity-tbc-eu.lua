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
	built = 1798876761,
	builtText = "2027-01-02 02:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Daisyqt|spineshatter"] = { 26, 32, 36, 436 },
			["Clivv|spineshatter"] = { 23, 29, 30, 436 },
			["Nimmsi|thunderstrike"] = { 22, 13, 44, 693 },
			["Phukkhislife|thunderstrike"] = { 22, 13, 44, 693 },
			["Guzimir|spineshatter"] = { 16, 13, 39, 459 },
			["Mblol|spineshatter"] = { 16, 13, 83, 460 },
			["Íspøvéð|spineshatter"] = { 13, 15, -14, 509 },
			["Zeby|spineshatter"] = { 13, 15, -35, 509 },
			["Rahelxøxø|spineshatter"] = { 18, 7, -66, 404 },
			["Mykaratist|spineshatter"] = { 16, 7, 237, 395 },
			["Rickypeepee|spineshatter"] = { 16, 7, 110, 406 },
			["Drainèr|spineshatter"] = { 10, 12, -49, 403 },
			["Schurkelade|spineshatter"] = { 12, 8, -17, 390 },
			["Xnatry|spineshatter"] = { 9, 11, -53, 405 },
			["Taurenglory|spineshatter"] = { 9, 6, 110, 496 },
			["Meramoon|spineshatter"] = { 6, 7, -49, 501 },
			["Tomatohead|spineshatter"] = { 6, 7, -49, 500 },
			["Anla|spineshatter"] = { 7, 5, 19, 434 },
			["Qusy|spineshatter"] = { 7, 5, 78, 579 },
			["Driljr|spineshatter"] = { 6, 5, -40, 669 },
			["Fbiopenop|spineshatter"] = { 6, 5, 55, 482 },
			["Lexingtón|spineshatter"] = { 6, 5, 2, 504 },
			["Davedosx|spineshatter"] = { 5, 5, -33, 627 },
			["Milkywetspot|spineshatter"] = { 5, 5, -24, 627 },
			["Oînk|spineshatter"] = { 6, 4, -44, 500 },
			["Leekar|spineshatter"] = { 6, 3, 51, 705 },
			["Anlaa|spineshatter"] = { 5, 2, 50, 525 },
			["Ilovejade|spineshatter"] = { 1, 6, -52, 672 },
			["Invinciblexx|spineshatter"] = { 1, 6, -52, 672 },
			["Crabzxtrapzx|spineshatter"] = { 2, 4, -36, 595 },
			["Évident|spineshatter"] = { 6, 0, 31, 637 },
			["Ironrambo|spineshatter"] = { 6, 0, 31, 630 },
			["Málte|spineshatter"] = { 2, 4, -41, 596 },
			["Derssia|spineshatter"] = { 2, 3, -36, 686 },
			["Aziegødx|spineshatter"] = { 3, 1, 18, 430 },
			["Crabzx|spineshatter"] = { 1, 2, -12, 635 },
			["Màlte|spineshatter"] = { 1, 2, -24, 634 },
			["Darkmid|spineshatter"] = { 1, 1, 5, 525 },
			["Hangaa|spineshatter"] = { 0, 2, -23, 525 },
			["Obeesi|spineshatter"] = { 1, 1, -6, 525 },
			["Temuworldles|spineshatter"] = { 1, 1, 2, 606 },
			["Mâdàrá|spineshatter"] = { 0, 1, -9, 525 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 26, 32, 36, 436 },
			["Daisyqt|spineshatter"] = { 26, 32, 36, 436 },
			["Mblol|spineshatter"] = { 19, 18, 36, 460 },
			["Nimmsi|thunderstrike"] = { 22, 13, 44, 693 },
			["Phukkhislife|thunderstrike"] = { 22, 13, 44, 693 },
			["Guzimir|spineshatter"] = { 16, 13, 39, 459 },
			["Íspøvéð|spineshatter"] = { 13, 15, -14, 509 },
			["Zeby|spineshatter"] = { 13, 15, -35, 509 },
			["Rahelxøxø|spineshatter"] = { 18, 7, -66, 404 },
			["Mykaratist|spineshatter"] = { 16, 7, 237, 395 },
			["Rickypeepee|spineshatter"] = { 16, 7, 110, 406 },
			["Drainèr|spineshatter"] = { 10, 12, -49, 403 },
			["Schurkelade|spineshatter"] = { 12, 9, -36, 390 },
			["Xnatry|spineshatter"] = { 9, 11, -53, 405 },
			["Fbiopenop|spineshatter"] = { 9, 9, 5, 482 },
			["Taurenglory|spineshatter"] = { 9, 6, 110, 496 },
			["Meramoon|spineshatter"] = { 6, 7, -49, 501 },
			["Quernx|spineshatter"] = { 9, 4, 34, 919 },
			["Stupidänimal|spineshatter"] = { 9, 4, 34, 918 },
			["Tomatohead|spineshatter"] = { 6, 7, -49, 500 },
			["Anla|spineshatter"] = { 7, 5, 19, 434 },
			["Praysx|spineshatter"] = { 6, 6, -70, 780 },
			["Qusy|spineshatter"] = { 7, 5, 78, 579 },
			["Scratm|spineshatter"] = { 6, 6, -35, 778 },
			["Driljr|spineshatter"] = { 6, 5, -40, 669 },
			["Lexingtón|spineshatter"] = { 6, 5, 2, 504 },
			["Davedosx|spineshatter"] = { 5, 5, -33, 627 },
			["Ilovejade|spineshatter"] = { 3, 7, -46, 672 },
			["Invinciblexx|spineshatter"] = { 3, 7, -46, 672 },
			["Milkywetspot|spineshatter"] = { 5, 5, -24, 627 },
			["Nosoxx|thunderstrike"] = { 4, 6, -49, 756 },
			["Oînk|spineshatter"] = { 6, 4, -44, 500 },
			["Leekar|spineshatter"] = { 6, 3, 51, 705 },
			["Anlaa|spineshatter"] = { 5, 2, 50, 525 },
			["Crabzxtrapzx|spineshatter"] = { 2, 4, -36, 595 },
			["Évident|spineshatter"] = { 6, 0, 31, 637 },
			["Ironrambo|spineshatter"] = { 6, 0, 31, 630 },
			["Málte|spineshatter"] = { 2, 4, -41, 596 },
			["Derssia|spineshatter"] = { 2, 3, -36, 686 },
			["Aziegødx|spineshatter"] = { 3, 1, 18, 430 },
			["Crabzx|spineshatter"] = { 1, 2, -12, 635 },
			["Màlte|spineshatter"] = { 1, 2, -24, 634 },
			["Darkmid|spineshatter"] = { 1, 1, 5, 525 },
			["Hangaa|spineshatter"] = { 0, 2, -23, 525 },
			["Myrtilles|spineshatter"] = { 2, 0, 10, 1062 },
			["Obeesi|spineshatter"] = { 1, 1, -6, 525 },
			["Temuworldles|spineshatter"] = { 1, 1, 2, 606 },
			["Bernadotte|thunderstrike"] = { 1, 0, 3, 1030 },
			["Brubru|spineshatter"] = { 0, 1, -17, 1037 },
			["Mâdàrá|spineshatter"] = { 0, 1, -9, 525 },
			["Maviax|spineshatter"] = { 1, 0, 8, 885 },
			["Monstertilin|thunderstrike"] = { 1, 0, 3, 1006 },
			["Pipøup|spineshatter"] = { 1, 0, 8, 885 },
			["Syztem|spineshatter"] = { 0, 1, -14, 998 },
		},
	},
}

