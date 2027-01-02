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
	built = 1798873162,
	builtText = "2027-01-02 01:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Rahelxøxø|spineshatter"] = { 12, 2, -33, 344 },
			["Drainèr|spineshatter"] = { 4, 7, -42, 343 },
			["Schurkelade|spineshatter"] = { 6, 5, -29, 330 },
			["Xnatry|spineshatter"] = { 4, 7, -42, 345 },
			["Mykaratist|spineshatter"] = { 5, 4, 59, 335 },
			["Rickypeepee|spineshatter"] = { 5, 4, 17, 346 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Daisyqt|spineshatter"] = { 26, 32, 36, 376 },
			["Clivv|spineshatter"] = { 23, 29, 30, 376 },
			["Nimmsi|thunderstrike"] = { 22, 13, 44, 633 },
			["Phukkhislife|thunderstrike"] = { 22, 13, 44, 633 },
			["Guzimir|spineshatter"] = { 16, 13, 39, 399 },
			["Mblol|spineshatter"] = { 16, 13, 83, 400 },
			["Íspøvéð|spineshatter"] = { 13, 15, -14, 449 },
			["Zeby|spineshatter"] = { 13, 15, -35, 449 },
			["Rahelxøxø|spineshatter"] = { 18, 7, -66, 344 },
			["Mykaratist|spineshatter"] = { 16, 7, 237, 335 },
			["Rickypeepee|spineshatter"] = { 16, 7, 110, 346 },
			["Drainèr|spineshatter"] = { 10, 12, -49, 343 },
			["Schurkelade|spineshatter"] = { 12, 8, -17, 330 },
			["Xnatry|spineshatter"] = { 9, 11, -53, 345 },
			["Taurenglory|spineshatter"] = { 9, 6, 110, 436 },
			["Meramoon|spineshatter"] = { 6, 7, -49, 441 },
			["Tomatohead|spineshatter"] = { 6, 7, -49, 440 },
			["Anla|spineshatter"] = { 7, 5, 19, 374 },
			["Praysx|spineshatter"] = { 6, 6, -70, 720 },
			["Qusy|spineshatter"] = { 7, 5, 78, 519 },
			["Scratm|spineshatter"] = { 6, 6, -35, 718 },
			["Driljr|spineshatter"] = { 6, 5, -40, 609 },
			["Fbiopenop|spineshatter"] = { 6, 5, 55, 422 },
			["Lexingtón|spineshatter"] = { 6, 5, 2, 444 },
			["Davedosx|spineshatter"] = { 5, 5, -33, 567 },
			["Milkywetspot|spineshatter"] = { 5, 5, -24, 567 },
			["Nosoxx|thunderstrike"] = { 4, 6, -49, 696 },
			["Oînk|spineshatter"] = { 6, 4, -44, 440 },
			["Leekar|spineshatter"] = { 6, 3, 51, 645 },
			["Anlaa|spineshatter"] = { 5, 2, 50, 465 },
			["Ilovejade|spineshatter"] = { 1, 6, -52, 612 },
			["Invinciblexx|spineshatter"] = { 1, 6, -52, 612 },
			["Crabzxtrapzx|spineshatter"] = { 2, 4, -36, 535 },
			["Évident|spineshatter"] = { 6, 0, 31, 577 },
			["Ironrambo|spineshatter"] = { 6, 0, 31, 570 },
			["Málte|spineshatter"] = { 2, 4, -41, 536 },
			["Derssia|spineshatter"] = { 2, 3, -36, 626 },
			["Aziegødx|spineshatter"] = { 3, 1, 18, 371 },
			["Crabzx|spineshatter"] = { 1, 2, -12, 575 },
			["Màlte|spineshatter"] = { 1, 2, -24, 574 },
			["Darkmid|spineshatter"] = { 1, 1, 5, 465 },
			["Hangaa|spineshatter"] = { 0, 2, -23, 465 },
			["Obeesi|spineshatter"] = { 1, 1, -6, 465 },
			["Temuworldles|spineshatter"] = { 1, 1, 2, 546 },
			["Mâdàrá|spineshatter"] = { 0, 1, -9, 465 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 26, 32, 36, 376 },
			["Daisyqt|spineshatter"] = { 26, 32, 36, 376 },
			["Mblol|spineshatter"] = { 19, 18, 36, 400 },
			["Nimmsi|thunderstrike"] = { 22, 13, 44, 633 },
			["Phukkhislife|thunderstrike"] = { 22, 13, 44, 633 },
			["Guzimir|spineshatter"] = { 16, 13, 39, 399 },
			["Íspøvéð|spineshatter"] = { 13, 15, -14, 449 },
			["Zeby|spineshatter"] = { 13, 15, -35, 449 },
			["Rahelxøxø|spineshatter"] = { 18, 7, -66, 344 },
			["Mykaratist|spineshatter"] = { 16, 7, 237, 335 },
			["Rickypeepee|spineshatter"] = { 16, 7, 110, 346 },
			["Drainèr|spineshatter"] = { 10, 12, -49, 343 },
			["Schurkelade|spineshatter"] = { 12, 9, -36, 330 },
			["Xnatry|spineshatter"] = { 9, 11, -53, 345 },
			["Fbiopenop|spineshatter"] = { 9, 9, 5, 422 },
			["Taurenglory|spineshatter"] = { 9, 6, 110, 436 },
			["Meramoon|spineshatter"] = { 6, 7, -49, 441 },
			["Quernx|spineshatter"] = { 9, 4, 34, 859 },
			["Stupidänimal|spineshatter"] = { 9, 4, 34, 858 },
			["Tomatohead|spineshatter"] = { 6, 7, -49, 440 },
			["Anla|spineshatter"] = { 7, 5, 19, 374 },
			["Praysx|spineshatter"] = { 6, 6, -70, 720 },
			["Qusy|spineshatter"] = { 7, 5, 78, 519 },
			["Scratm|spineshatter"] = { 6, 6, -35, 718 },
			["Driljr|spineshatter"] = { 6, 5, -40, 609 },
			["Lexingtón|spineshatter"] = { 6, 5, 2, 444 },
			["Davedosx|spineshatter"] = { 5, 5, -33, 567 },
			["Ilovejade|spineshatter"] = { 3, 7, -46, 612 },
			["Invinciblexx|spineshatter"] = { 3, 7, -46, 612 },
			["Milkywetspot|spineshatter"] = { 5, 5, -24, 567 },
			["Nosoxx|thunderstrike"] = { 4, 6, -49, 696 },
			["Oînk|spineshatter"] = { 6, 4, -44, 440 },
			["Leekar|spineshatter"] = { 6, 3, 51, 645 },
			["Anlaa|spineshatter"] = { 5, 2, 50, 465 },
			["Crabzxtrapzx|spineshatter"] = { 2, 4, -36, 535 },
			["Évident|spineshatter"] = { 6, 0, 31, 577 },
			["Ironrambo|spineshatter"] = { 6, 0, 31, 570 },
			["Málte|spineshatter"] = { 2, 4, -41, 536 },
			["Derssia|spineshatter"] = { 2, 3, -36, 626 },
			["Aziegødx|spineshatter"] = { 3, 1, 18, 371 },
			["Crabzx|spineshatter"] = { 1, 2, -12, 575 },
			["Màlte|spineshatter"] = { 1, 2, -24, 574 },
			["Darkmid|spineshatter"] = { 1, 1, 5, 465 },
			["Hangaa|spineshatter"] = { 0, 2, -23, 465 },
			["Myrtilles|spineshatter"] = { 2, 0, 10, 1002 },
			["Obeesi|spineshatter"] = { 1, 1, -6, 465 },
			["Temuworldles|spineshatter"] = { 1, 1, 2, 546 },
			["Bernadotte|thunderstrike"] = { 1, 0, 3, 970 },
			["Brubru|spineshatter"] = { 0, 1, -17, 977 },
			["Mâdàrá|spineshatter"] = { 0, 1, -9, 465 },
			["Maviax|spineshatter"] = { 1, 0, 8, 825 },
			["Monstertilin|thunderstrike"] = { 1, 0, 3, 946 },
			["Pipøup|spineshatter"] = { 1, 0, 8, 825 },
			["Syztem|spineshatter"] = { 0, 1, -14, 938 },
		},
	},
}

