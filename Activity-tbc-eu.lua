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
	built = 1798880364,
	builtText = "2027-01-02 03:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 22, 50, 496 },
			["Daisyqt|spineshatter"] = { 19, 22, 50, 496 },
			["Íspøvéð|spineshatter"] = { 13, 15, -14, 569 },
			["Zeby|spineshatter"] = { 13, 15, -35, 569 },
			["Mykaratist|spineshatter"] = { 16, 7, 237, 456 },
			["Rickypeepee|spineshatter"] = { 16, 7, 110, 466 },
			["Schurkelade|spineshatter"] = { 12, 8, -17, 450 },
			["Guzimir|spineshatter"] = { 10, 9, 26, 519 },
			["Mblol|spineshatter"] = { 10, 9, 50, 520 },
			["Drainèr|spineshatter"] = { 8, 10, -34, 463 },
			["Xnatry|spineshatter"] = { 8, 9, -28, 465 },
			["Taurenglory|spineshatter"] = { 9, 6, 110, 556 },
			["Rahelxøxø|spineshatter"] = { 12, 2, -33, 464 },
			["Meramoon|spineshatter"] = { 6, 7, -49, 561 },
			["Tomatohead|spineshatter"] = { 6, 7, -49, 560 },
			["Anla|spineshatter"] = { 7, 5, 19, 494 },
			["Fbiopenop|spineshatter"] = { 6, 5, 55, 542 },
			["Lexingtón|spineshatter"] = { 6, 5, 2, 564 },
			["Davedosx|spineshatter"] = { 5, 5, -33, 687 },
			["Milkywetspot|spineshatter"] = { 5, 5, -24, 687 },
			["Oînk|spineshatter"] = { 6, 4, -44, 560 },
			["Anlaa|spineshatter"] = { 5, 2, 50, 585 },
			["Crabzxtrapzx|spineshatter"] = { 2, 4, -36, 655 },
			["Évident|spineshatter"] = { 6, 0, 31, 697 },
			["Ironrambo|spineshatter"] = { 6, 0, 31, 690 },
			["Málte|spineshatter"] = { 2, 4, -41, 656 },
			["Aziegødx|spineshatter"] = { 3, 1, 18, 491 },
			["Crabzx|spineshatter"] = { 1, 2, -12, 695 },
			["Màlte|spineshatter"] = { 1, 2, -24, 694 },
			["Qusy|spineshatter"] = { 1, 2, -10, 639 },
			["Darkmid|spineshatter"] = { 1, 1, 5, 585 },
			["Hangaa|spineshatter"] = { 0, 2, -23, 585 },
			["Obeesi|spineshatter"] = { 1, 1, -6, 585 },
			["Mâdàrá|spineshatter"] = { 0, 1, -9, 585 },
			["Temuworldles|spineshatter"] = { 0, 1, -7, 666 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 26, 32, 36, 496 },
			["Daisyqt|spineshatter"] = { 26, 32, 36, 496 },
			["Mblol|spineshatter"] = { 19, 18, 36, 520 },
			["Nimmsi|thunderstrike"] = { 22, 13, 44, 753 },
			["Phukkhislife|thunderstrike"] = { 22, 13, 44, 753 },
			["Guzimir|spineshatter"] = { 16, 13, 39, 519 },
			["Íspøvéð|spineshatter"] = { 13, 15, -14, 569 },
			["Zeby|spineshatter"] = { 13, 15, -35, 569 },
			["Rahelxøxø|spineshatter"] = { 18, 7, -66, 464 },
			["Mykaratist|spineshatter"] = { 16, 7, 237, 456 },
			["Rickypeepee|spineshatter"] = { 16, 7, 110, 466 },
			["Drainèr|spineshatter"] = { 10, 12, -49, 463 },
			["Schurkelade|spineshatter"] = { 12, 9, -36, 450 },
			["Xnatry|spineshatter"] = { 9, 11, -53, 465 },
			["Fbiopenop|spineshatter"] = { 9, 9, 5, 542 },
			["Taurenglory|spineshatter"] = { 9, 6, 110, 556 },
			["Meramoon|spineshatter"] = { 6, 7, -49, 561 },
			["Quernx|spineshatter"] = { 9, 4, 34, 979 },
			["Stupidänimal|spineshatter"] = { 9, 4, 34, 978 },
			["Tomatohead|spineshatter"] = { 6, 7, -49, 560 },
			["Anla|spineshatter"] = { 7, 5, 19, 494 },
			["Praysx|spineshatter"] = { 6, 6, -70, 840 },
			["Qusy|spineshatter"] = { 7, 5, 78, 639 },
			["Scratm|spineshatter"] = { 6, 6, -35, 838 },
			["Driljr|spineshatter"] = { 6, 5, -40, 729 },
			["Lexingtón|spineshatter"] = { 6, 5, 2, 564 },
			["Davedosx|spineshatter"] = { 5, 5, -33, 687 },
			["Ilovejade|spineshatter"] = { 3, 7, -46, 732 },
			["Invinciblexx|spineshatter"] = { 3, 7, -46, 732 },
			["Milkywetspot|spineshatter"] = { 5, 5, -24, 687 },
			["Nosoxx|thunderstrike"] = { 4, 6, -49, 816 },
			["Oînk|spineshatter"] = { 6, 4, -44, 560 },
			["Leekar|spineshatter"] = { 6, 3, 51, 765 },
			["Anlaa|spineshatter"] = { 5, 2, 50, 585 },
			["Crabzxtrapzx|spineshatter"] = { 2, 4, -36, 655 },
			["Évident|spineshatter"] = { 6, 0, 31, 697 },
			["Ironrambo|spineshatter"] = { 6, 0, 31, 690 },
			["Málte|spineshatter"] = { 2, 4, -41, 656 },
			["Derssia|spineshatter"] = { 2, 3, -36, 747 },
			["Aziegødx|spineshatter"] = { 3, 1, 18, 491 },
			["Crabzx|spineshatter"] = { 1, 2, -12, 695 },
			["Màlte|spineshatter"] = { 1, 2, -24, 694 },
			["Darkmid|spineshatter"] = { 1, 1, 5, 585 },
			["Hangaa|spineshatter"] = { 0, 2, -23, 585 },
			["Myrtilles|spineshatter"] = { 2, 0, 10, 1122 },
			["Obeesi|spineshatter"] = { 1, 1, -6, 585 },
			["Temuworldles|spineshatter"] = { 1, 1, 2, 666 },
			["Bernadotte|thunderstrike"] = { 1, 0, 3, 1090 },
			["Brubru|spineshatter"] = { 0, 1, -17, 1097 },
			["Mâdàrá|spineshatter"] = { 0, 1, -9, 585 },
			["Maviax|spineshatter"] = { 1, 0, 8, 945 },
			["Monstertilin|thunderstrike"] = { 1, 0, 3, 1066 },
			["Pipøup|spineshatter"] = { 1, 0, 8, 945 },
			["Syztem|spineshatter"] = { 0, 1, -14, 1058 },
		},
	},
}

