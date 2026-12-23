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

ns.ACTIVITY_BY_REGION["us"] = {
	built = 1798041594,
	builtText = "2026-12-23 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Nebupeach|nazgrim"] = { 0, 3, -39, 299 },
			["Piratepete|raden"] = { 3, 0, 63, 223 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 24, 20, -10, 414 },
			["Virtuoso|raden"] = { 24, 20, -10, 412 },
			["Nebuboom|nazgrim"] = { 9, 23, -26, 403 },
			["Pisch|arugal-au"] = { 7, 10, -32, 462 },
			["Reckology|raden"] = { 7, 10, -65, 377 },
			["Champmage|raden"] = { 10, 6, 43, 583 },
			["Statticw|arugal-au"] = { 7, 7, 55, 414 },
			["Kazakuz|raden"] = { 8, 5, 76, 466 },
			["Reckington|raden"] = { 13, 0, 47, 528 },
			["ßlakee|pagle"] = { 8, 5, 167, 465 },
			["Xntrixxz|arugal-au"] = { 13, 0, 52, 528 },
			["Angrycubanx|raden"] = { 11, 1, 246, 428 },
			["Hifukface|raden"] = { 5, 7, -16, 680 },
			["Nuzzles|raden"] = { 6, 6, 15, 550 },
			["Sadarade|raden"] = { 6, 6, 3, 549 },
			["Atreyuz|galakras"] = { 8, 3, 72, 618 },
			["Dankenbrew|lei-shen"] = { 8, 3, 60, 616 },
			["Apechamp|raden"] = { 5, 5, 1, 681 },
			["Blankisa|raden"] = { 1, 9, -28, 403 },
			["Fctry|raden"] = { 5, 5, -18, 680 },
			["Washeduptko|raden"] = { 5, 5, 17, 679 },
			["Nebupeach|nazgrim"] = { 3, 6, -47, 299 },
			["Oddenuff|immerseus"] = { 5, 4, 47, 516 },
			["Piratepete|raden"] = { 7, 2, 130, 223 },
			["Suxatheals|pagle"] = { 5, 4, 22, 403 },
			["Damacus|raden"] = { 4, 4, 4, 584 },
			["Doorsil|galakras"] = { 0, 8, -38, 462 },
			["Gúrú|pagle"] = { 3, 5, -17, 685 },
			["Qrux|pagle"] = { 4, 4, 4, 583 },
			["Trojanbubble|raden"] = { 3, 5, -24, 686 },
			["Daburghcuz|pagle"] = { 3, 3, -1, 698 },
			["Enhanstow|galakras"] = { 3, 3, 57, 700 },
			["Saintjuan|raden"] = { 3, 3, -2, 583 },
			["Fktry|raden"] = { 1, 4, -21, 623 },
			["Naïlo|galakras"] = { 1, 4, 21, 678 },
			["Slumpfoo|raden"] = { 1, 4, -25, 621 },
			["Carnilumen|pagle"] = { 0, 3, -15, 583 },
			["Savvy|immerseus"] = { 0, 3, -5, 701 },
			["Aisten|galakras"] = { 0, 2, -19, 648 },
			["Dankenstein|lei-shen"] = { 0, 2, -15, 646 },
			["Fatmanscoop|raden"] = { 0, 2, -22, 403 },
			["Isabellee|raden"] = { 0, 2, -12, 583 },
			["Laranja|raden"] = { 0, 2, -23, 403 },
			["Mekimeij|raden"] = { 1, 0, 8, 649 },
			["Møonxz|raden"] = { 1, 0, 17, 583 },
			["Mtnbrews|raden"] = { 0, 1, -6, 434 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 30, 32, -48, 414 },
			["Virtuoso|raden"] = { 30, 32, -48, 412 },
			["Nebuboom|nazgrim"] = { 17, 26, 12, 403 },
			["Blankisa|raden"] = { 9, 12, 33, 403 },
			["Pisch|arugal-au"] = { 7, 10, -32, 462 },
			["Reckology|raden"] = { 7, 10, -65, 377 },
			["Champmage|raden"] = { 10, 6, 43, 583 },
			["Nattywarrior|raden"] = { 11, 3, 26, 733 },
			["Squeezyx|raden"] = { 11, 3, 259, 732 },
			["Statticw|arugal-au"] = { 7, 7, 55, 414 },
			["Kazakuz|raden"] = { 8, 5, 76, 466 },
			["Reckington|raden"] = { 13, 0, 47, 528 },
			["ßlakee|pagle"] = { 8, 5, 167, 465 },
			["Xntrixxz|arugal-au"] = { 13, 0, 52, 528 },
			["Angrycubanx|raden"] = { 11, 1, 246, 428 },
			["Hifukface|raden"] = { 5, 7, -16, 680 },
			["Nebupeach|nazgrim"] = { 6, 6, -28, 299 },
			["Nuzzles|raden"] = { 6, 6, 15, 550 },
			["Sadarade|raden"] = { 6, 6, 3, 549 },
			["Atreyuz|galakras"] = { 8, 3, 72, 618 },
			["Dankenbrew|lei-shen"] = { 8, 3, 60, 616 },
			["Apechamp|raden"] = { 5, 5, 1, 681 },
			["Fctry|raden"] = { 5, 5, -18, 680 },
			["Saintjuan|raden"] = { 7, 3, 24, 583 },
			["Washeduptko|raden"] = { 5, 5, 17, 679 },
			["Mwgødx|raden"] = { 6, 3, -6, 840 },
			["Oddenuff|immerseus"] = { 5, 4, 47, 516 },
			["Piratepete|raden"] = { 7, 2, 130, 223 },
			["Soyinfelíz|raden"] = { 6, 3, -23, 763 },
			["Suxatheals|pagle"] = { 5, 4, 22, 403 },
			["Damacus|raden"] = { 4, 4, 4, 584 },
			["Doorsil|galakras"] = { 0, 8, -38, 462 },
			["Enhanstow|galakras"] = { 3, 5, 46, 700 },
			["Gúrú|pagle"] = { 3, 5, -17, 685 },
			["Qrux|pagle"] = { 4, 4, 4, 583 },
			["Trojanbubble|raden"] = { 3, 5, -24, 686 },
			["Daburghcuz|pagle"] = { 3, 4, -4, 698 },
			["Brètt|raden"] = { 0, 6, 0, 796 },
			["Dankenshroom|lei-shen"] = { 2, 4, -3, 734 },
			["Naïlo|galakras"] = { 2, 4, 43, 678 },
			["Fktry|raden"] = { 1, 4, -21, 623 },
			["Slumpfoo|raden"] = { 1, 4, -25, 621 },
			["Dankendwarf|pagle"] = { 3, 1, 33, 784 },
			["Fingrplay|raden"] = { 3, 1, 41, 777 },
			["Blicko|pagle"] = { 1, 2, -32, 832 },
			["Carnilumen|pagle"] = { 0, 3, -15, 583 },
			["Hashie|pagle"] = { 1, 2, -22, 832 },
			["Savvy|immerseus"] = { 0, 3, -5, 701 },
			["Strikebike|pagle"] = { 0, 3, 0, 785 },
			["Aisten|galakras"] = { 0, 2, -19, 648 },
			["Blankis|raden"] = { 0, 2, -13, 724 },
			["Dankenstein|lei-shen"] = { 0, 2, -15, 646 },
			["Fatmanscoop|raden"] = { 0, 2, -22, 403 },
			["Innoofirgize|raden"] = { 0, 2, -31, 776 },
			["Isabellee|raden"] = { 0, 2, -12, 583 },
			["Laranja|raden"] = { 0, 2, -23, 403 },
			["Magdalenia|pagle"] = { 0, 2, -12, 723 },
			["Deathmoves|galakras"] = { 0, 1, 0, 784 },
			["Dotdotgoose|immerseus"] = { 0, 1, 0, 793 },
			["Jaymayn|raden"] = { 0, 1, 0, 866 },
			["Mekimeij|raden"] = { 1, 0, 8, 649 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 772 },
			["Møonxz|raden"] = { 1, 0, 17, 583 },
			["Mtnbrews|raden"] = { 0, 1, -6, 434 },
			["Rastafrost|galakras"] = { 0, 1, -5, 769 },
		},
	},
}

