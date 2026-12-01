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
	built = 1796144390,
	builtText = "2026-12-01 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 0, 3, -15, 10 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 0, 3, -15, 10 },
			["Aalterego|pagle"] = { 0, 1, -13, 105 },
			["Sashastorm|pagle"] = { 1, 0, 22, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Sifus|pagle"] = { 2, 6, -58, 284 },
			["Møønzx|galakras"] = { 0, 3, -15, 10 },
			["Aalterego|pagle"] = { 0, 1, -13, 105 },
			["Sashastorm|pagle"] = { 1, 0, 22, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fctry|raden"] = { 18, 18, 38, 609 },
			["Rëyy|raden"] = { 18, 18, 66, 608 },
			["Pisch|arugal-au"] = { 12, 23, -165, 373 },
			["Sifus|pagle"] = { 12, 23, -117, 284 },
			["Äñtòñçhígûrh|raden"] = { 18, 12, -2, 623 },
			["Virtuoso|raden"] = { 18, 12, -2, 626 },
			["Fingrplay|raden"] = { 6, 18, 115, 558 },
			["Aleves|pagle"] = { 19, 2, 313, 522 },
			["Guanyîn|raden"] = { 8, 11, -31, 540 },
			["Radendznuts|raden"] = { 8, 11, -25, 537 },
			["Sandbunny|pagle"] = { 12, 2, 80, 632 },
			["Tigrexwp|raden"] = { 12, 2, 44, 630 },
			["Nilio|raden"] = { 4, 9, 14, 557 },
			["Atreyuz|galakras"] = { 5, 7, -11, 707 },
			["Dankenbrew|lei-shen"] = { 5, 7, -11, 708 },
			["Bbqwingz|raden"] = { 4, 7, 17, 644 },
			["Codiplay|pagle"] = { 4, 7, -52, 644 },
			["Fabermors|pagle"] = { 2, 9, -19, 464 },
			["Sashastorm|pagle"] = { 1, 7, 7, 105 },
			["Drogon|immerseus"] = { 4, 3, 11, 698 },
			["Møonxz|raden"] = { 3, 4, 2, 464 },
			["Tharealnerds|pagle"] = { 4, 3, 3, 672 },
			["Buckup|pagle"] = { 3, 3, -2, 692 },
			["Hifukface|raden"] = { 3, 3, 4, 691 },
			["Sheerwill|pagle"] = { 3, 3, 18, 476 },
			["Cconsequence|raden"] = { 4, 1, 46, 608 },
			["Jujubeanz|raden"] = { 4, 1, 21, 618 },
			["Dabddaddy|raden"] = { 3, 1, 24, 426 },
			["Igothis|galakras"] = { 0, 4, -36, 644 },
			["Mòónfirebeam|raden"] = { 3, 1, 8, 427 },
			["Judaahh|arugal-au"] = { 1, 2, 6, 538 },
			["Møønzx|galakras"] = { 0, 3, -15, 10 },
			["Pablosanchez|raden"] = { 2, 1, 17, 644 },
			["Dorsil|galakras"] = { 1, 1, -8, 589 },
			["Livingsteak|galakras"] = { 0, 2, -6, 464 },
			["Aalterego|pagle"] = { 0, 1, -13, 105 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fctry|raden"] = { 25, 24, 28, 609 },
			["Rëyy|raden"] = { 25, 24, 78, 608 },
			["Äñtòñçhígûrh|raden"] = { 23, 19, -43, 623 },
			["Virtuoso|raden"] = { 23, 19, -43, 626 },
			["Pisch|arugal-au"] = { 12, 23, -165, 373 },
			["Sifus|pagle"] = { 12, 23, -117, 284 },
			["Atreyuz|galakras"] = { 18, 16, 34, 707 },
			["Dankenbrew|lei-shen"] = { 18, 16, 32, 708 },
			["Guanyîn|raden"] = { 11, 16, -51, 540 },
			["Radendznuts|raden"] = { 11, 16, -40, 537 },
			["Fingrplay|raden"] = { 6, 18, 115, 558 },
			["Aleves|pagle"] = { 19, 2, 313, 522 },
			["Sponsorx|raden"] = { 13, 8, 594, 766 },
			["Ecafkcufhi|raden"] = { 8, 12, -41, 824 },
			["Roach|raden"] = { 8, 12, -42, 839 },
			["Drzynphd|raden"] = { 16, 3, -32, 752 },
			["Teatable|raden"] = { 16, 3, -32, 751 },
			["Champmage|raden"] = { 9, 5, 22, 766 },
			["Fabermors|pagle"] = { 2, 12, -27, 464 },
			["Sandbunny|pagle"] = { 12, 2, 80, 632 },
			["Tigrexwp|raden"] = { 12, 2, 44, 630 },
			["Nilio|raden"] = { 4, 9, 14, 557 },
			["Bbqwingz|raden"] = { 4, 7, 17, 644 },
			["Codiplay|pagle"] = { 4, 7, -52, 644 },
			["Echodotx|raden"] = { 5, 6, 22, 736 },
			["Gelonad|raden"] = { 5, 6, 77, 737 },
			["Imperïa|pagle"] = { 7, 4, 5, 845 },
			["Vseraphim|immerseus"] = { 7, 4, 5, 844 },
			["Dabddaddy|raden"] = { 4, 6, 11, 426 },
			["Tharealnerds|pagle"] = { 7, 3, 17, 672 },
			["Apechamp|raden"] = { 4, 4, 24, 735 },
			["Cnty|pagle"] = { 0, 8, 0, 824 },
			["Sashastorm|pagle"] = { 1, 7, 7, 105 },
			["Sombodee|pagle"] = { 2, 6, -39, 887 },
			["Wowamazingcc|raden"] = { 2, 6, -42, 885 },
			["Drogon|immerseus"] = { 4, 3, 11, 698 },
			["Møonxz|raden"] = { 3, 4, 2, 464 },
			["Tamerak|raden"] = { 3, 4, 3, 866 },
			["Bamboi|pagle"] = { 2, 4, 3, 855 },
			["Buckup|pagle"] = { 3, 3, -2, 692 },
			["Cconsequence|raden"] = { 5, 1, 61, 608 },
			["Hifukface|raden"] = { 3, 3, 4, 691 },
			["Horniaf|pagle"] = { 2, 4, 2, 854 },
			["Sheerwill|pagle"] = { 3, 3, 18, 476 },
			["Jujubeanz|raden"] = { 4, 1, 21, 618 },
			["Mòónfirebeam|raden"] = { 4, 1, 20, 427 },
			["Donceno|nazgrim"] = { 0, 4, -36, 778 },
			["Euspy|raden"] = { 4, 0, 90, 969 },
			["Igothis|galakras"] = { 0, 4, -36, 644 },
			["Rettek|raden"] = { 0, 4, 0, 896 },
			["Dankenshroom|lei-shen"] = { 3, 0, 22, 1189 },
			["Garnaby|pagle"] = { 1, 2, 0, 731 },
			["Judaahh|arugal-au"] = { 1, 2, 6, 538 },
			["Møønzx|galakras"] = { 0, 3, -15, 10 },
			["Nf|raden"] = { 2, 1, 15, 759 },
			["Pablosanchez|raden"] = { 2, 1, 17, 644 },
			["Saintarmor|pagle"] = { 1, 2, -7, 721 },
			["Carnilumen|pagle"] = { 0, 2, -6, 824 },
			["Dorsil|galakras"] = { 1, 1, -8, 589 },
			["Jumpercablez|raden"] = { 0, 2, -27, 814 },
			["Livingsteak|galakras"] = { 0, 2, -6, 464 },
			["Plumxo|raden"] = { 2, 0, 20, 934 },
			["Terentino|raden"] = { 2, 0, 36, 917 },
			["Aalterego|pagle"] = { 0, 1, -13, 105 },
			["Dankorbs|pagle"] = { 0, 1, -15, 1013 },
			["Electabuzz|raden"] = { 1, 0, 8, 912 },
			["Hifvckface|raden"] = { 1, 0, 7, 954 },
			["Lôukî|pagle"] = { 0, 1, -3, 1238 },
			["Wongers|raden"] = { 0, 1, -11, 735 },
		},
	},
}

