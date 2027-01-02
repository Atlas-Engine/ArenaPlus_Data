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
	built = 1798869560,
	builtText = "2027-01-02 12:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 7, 7, 42, 316 },
			["Daisyqt|spineshatter"] = { 7, 7, 42, 316 },
			["Rahelxøxø|spineshatter"] = { 12, 2, -33, 284 },
			["Drainèr|spineshatter"] = { 4, 7, -42, 283 },
			["Schurkelade|spineshatter"] = { 6, 5, -29, 270 },
			["Xnatry|spineshatter"] = { 4, 7, -42, 285 },
			["Guzimir|spineshatter"] = { 4, 6, -15, 339 },
			["Mblol|spineshatter"] = { 4, 6, -6, 340 },
			["Mykaratist|spineshatter"] = { 5, 4, 59, 275 },
			["Rickypeepee|spineshatter"] = { 5, 4, 17, 286 },
			["Anla|spineshatter"] = { 4, 3, 17, 314 },
			["Aziegødx|spineshatter"] = { 3, 1, 18, 310 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 26, 32, 36, 316 },
			["Daisyqt|spineshatter"] = { 26, 32, 36, 316 },
			["Nimmsi|thunderstrike"] = { 22, 13, 44, 573 },
			["Phukkhislife|thunderstrike"] = { 22, 13, 44, 573 },
			["Guzimir|spineshatter"] = { 16, 13, 39, 339 },
			["Mblol|spineshatter"] = { 16, 13, 83, 340 },
			["Íspøvéð|spineshatter"] = { 13, 15, -14, 389 },
			["Zeby|spineshatter"] = { 13, 15, -35, 389 },
			["Rahelxøxø|spineshatter"] = { 18, 7, -66, 284 },
			["Mykaratist|spineshatter"] = { 16, 7, 237, 275 },
			["Rickypeepee|spineshatter"] = { 16, 7, 110, 286 },
			["Drainèr|spineshatter"] = { 10, 12, -49, 283 },
			["Schurkelade|spineshatter"] = { 12, 9, -36, 270 },
			["Xnatry|spineshatter"] = { 9, 11, -53, 285 },
			["Taurenglory|spineshatter"] = { 9, 6, 110, 376 },
			["Meramoon|spineshatter"] = { 6, 7, -49, 381 },
			["Tomatohead|spineshatter"] = { 6, 7, -49, 380 },
			["Anla|spineshatter"] = { 7, 5, 19, 314 },
			["Praysx|spineshatter"] = { 6, 6, -70, 660 },
			["Qusy|spineshatter"] = { 7, 5, 78, 459 },
			["Scratm|spineshatter"] = { 6, 6, -35, 658 },
			["Driljr|spineshatter"] = { 6, 5, -40, 549 },
			["Fbiopenop|spineshatter"] = { 6, 5, 55, 362 },
			["Lexingtón|spineshatter"] = { 6, 5, 2, 384 },
			["Davedosx|spineshatter"] = { 5, 5, -33, 507 },
			["Ilovejade|spineshatter"] = { 3, 7, -46, 552 },
			["Invinciblexx|spineshatter"] = { 3, 7, -46, 552 },
			["Milkywetspot|spineshatter"] = { 5, 5, -24, 507 },
			["Nosoxx|thunderstrike"] = { 4, 6, -49, 636 },
			["Oînk|spineshatter"] = { 6, 4, -44, 380 },
			["Leekar|spineshatter"] = { 6, 3, 51, 585 },
			["Anlaa|spineshatter"] = { 5, 2, 50, 405 },
			["Crabzxtrapzx|spineshatter"] = { 2, 4, -36, 475 },
			["Évident|spineshatter"] = { 6, 0, 31, 517 },
			["Ironrambo|spineshatter"] = { 6, 0, 31, 510 },
			["Málte|spineshatter"] = { 2, 4, -41, 476 },
			["Derssia|spineshatter"] = { 2, 3, -36, 566 },
			["Aziegødx|spineshatter"] = { 3, 1, 18, 310 },
			["Crabzx|spineshatter"] = { 1, 2, -12, 515 },
			["Màlte|spineshatter"] = { 1, 2, -24, 514 },
			["Darkmid|spineshatter"] = { 1, 1, 5, 405 },
			["Hangaa|spineshatter"] = { 0, 2, -23, 405 },
			["Obeesi|spineshatter"] = { 1, 1, -6, 405 },
			["Temuworldles|spineshatter"] = { 1, 1, 2, 486 },
			["Mâdàrá|spineshatter"] = { 0, 1, -9, 405 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 26, 32, 36, 316 },
			["Daisyqt|spineshatter"] = { 26, 32, 36, 316 },
			["Mblol|spineshatter"] = { 19, 18, 36, 340 },
			["Nimmsi|thunderstrike"] = { 22, 13, 44, 573 },
			["Phukkhislife|thunderstrike"] = { 22, 13, 44, 573 },
			["Guzimir|spineshatter"] = { 16, 13, 39, 339 },
			["Íspøvéð|spineshatter"] = { 13, 15, -14, 389 },
			["Zeby|spineshatter"] = { 13, 15, -35, 389 },
			["Rahelxøxø|spineshatter"] = { 18, 7, -66, 284 },
			["Mykaratist|spineshatter"] = { 16, 7, 237, 275 },
			["Rickypeepee|spineshatter"] = { 16, 7, 110, 286 },
			["Drainèr|spineshatter"] = { 10, 12, -49, 283 },
			["Schurkelade|spineshatter"] = { 12, 9, -36, 270 },
			["Xnatry|spineshatter"] = { 9, 11, -53, 285 },
			["Fbiopenop|spineshatter"] = { 9, 9, 5, 362 },
			["Taurenglory|spineshatter"] = { 9, 6, 110, 376 },
			["Meramoon|spineshatter"] = { 6, 7, -49, 381 },
			["Quernx|spineshatter"] = { 9, 4, 34, 799 },
			["Stupidänimal|spineshatter"] = { 9, 4, 34, 798 },
			["Tomatohead|spineshatter"] = { 6, 7, -49, 380 },
			["Anla|spineshatter"] = { 7, 5, 19, 314 },
			["Praysx|spineshatter"] = { 6, 6, -70, 660 },
			["Qusy|spineshatter"] = { 7, 5, 78, 459 },
			["Scratm|spineshatter"] = { 6, 6, -35, 658 },
			["Driljr|spineshatter"] = { 6, 5, -40, 549 },
			["Lexingtón|spineshatter"] = { 6, 5, 2, 384 },
			["Davedosx|spineshatter"] = { 5, 5, -33, 507 },
			["Ilovejade|spineshatter"] = { 3, 7, -46, 552 },
			["Invinciblexx|spineshatter"] = { 3, 7, -46, 552 },
			["Milkywetspot|spineshatter"] = { 5, 5, -24, 507 },
			["Nosoxx|thunderstrike"] = { 4, 6, -49, 636 },
			["Oînk|spineshatter"] = { 6, 4, -44, 380 },
			["Leekar|spineshatter"] = { 6, 3, 51, 585 },
			["Anlaa|spineshatter"] = { 5, 2, 50, 405 },
			["Crabzxtrapzx|spineshatter"] = { 2, 4, -36, 475 },
			["Évident|spineshatter"] = { 6, 0, 31, 517 },
			["Ironrambo|spineshatter"] = { 6, 0, 31, 510 },
			["Málte|spineshatter"] = { 2, 4, -41, 476 },
			["Derssia|spineshatter"] = { 2, 3, -36, 566 },
			["Aziegødx|spineshatter"] = { 3, 1, 18, 310 },
			["Crabzx|spineshatter"] = { 1, 2, -12, 515 },
			["Màlte|spineshatter"] = { 1, 2, -24, 514 },
			["Darkmid|spineshatter"] = { 1, 1, 5, 405 },
			["Hangaa|spineshatter"] = { 0, 2, -23, 405 },
			["Myrtilles|spineshatter"] = { 2, 0, 10, 942 },
			["Obeesi|spineshatter"] = { 1, 1, -6, 405 },
			["Temuworldles|spineshatter"] = { 1, 1, 2, 486 },
			["Bernadotte|thunderstrike"] = { 1, 0, 3, 910 },
			["Brubru|spineshatter"] = { 0, 1, -17, 917 },
			["Mâdàrá|spineshatter"] = { 0, 1, -9, 405 },
			["Maviax|spineshatter"] = { 1, 0, 8, 765 },
			["Monstertilin|thunderstrike"] = { 1, 0, 3, 886 },
			["Pipøup|spineshatter"] = { 1, 0, 8, 765 },
			["Syztem|spineshatter"] = { 0, 1, -14, 878 },
		},
	},
}

