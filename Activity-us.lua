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
	built = 1796140793,
	builtText = "2026-12-01 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Aalterego|pagle"] = { 0, 1, -13, 45 },
			["Sashastorm|pagle"] = { 1, 0, 22, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Aalterego|pagle"] = { 0, 1, -13, 45 },
			["Sashastorm|pagle"] = { 1, 0, 22, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Pisch|arugal-au"] = { 2, 6, -66, 313 },
			["Sifus|pagle"] = { 2, 6, -58, 224 },
			["Aalterego|pagle"] = { 0, 1, -13, 45 },
			["Sashastorm|pagle"] = { 1, 0, 22, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fctry|raden"] = { 18, 18, 38, 549 },
			["Rëyy|raden"] = { 18, 18, 66, 548 },
			["Pisch|arugal-au"] = { 12, 23, -165, 313 },
			["Sifus|pagle"] = { 12, 23, -117, 224 },
			["Äñtòñçhígûrh|raden"] = { 18, 12, -2, 563 },
			["Virtuoso|raden"] = { 18, 12, -2, 566 },
			["Fingrplay|raden"] = { 6, 18, 115, 498 },
			["Guanyîn|raden"] = { 9, 15, -61, 480 },
			["Radendznuts|raden"] = { 9, 15, -52, 477 },
			["Aleves|pagle"] = { 19, 2, 313, 462 },
			["Sandbunny|pagle"] = { 12, 2, 80, 572 },
			["Tigrexwp|raden"] = { 12, 2, 44, 570 },
			["Nilio|raden"] = { 4, 9, 14, 497 },
			["Atreyuz|galakras"] = { 5, 7, -11, 647 },
			["Dankenbrew|lei-shen"] = { 5, 7, -11, 648 },
			["Bbqwingz|raden"] = { 4, 7, 17, 584 },
			["Codiplay|pagle"] = { 4, 7, -52, 584 },
			["Echodotx|raden"] = { 5, 6, 22, 676 },
			["Fabermors|pagle"] = { 2, 9, -19, 404 },
			["Gelonad|raden"] = { 5, 6, 77, 677 },
			["Drzynphd|raden"] = { 9, 1, 7, 692 },
			["Champmage|raden"] = { 5, 3, 10, 706 },
			["Sashastorm|pagle"] = { 1, 7, 7, 45 },
			["Sponsorx|raden"] = { 5, 3, 117, 706 },
			["Drogon|immerseus"] = { 4, 3, 11, 638 },
			["Møonxz|raden"] = { 3, 4, 2, 404 },
			["Teatable|raden"] = { 6, 1, 4, 691 },
			["Tharealnerds|pagle"] = { 4, 3, 3, 612 },
			["Buckup|pagle"] = { 3, 3, -2, 632 },
			["Hifukface|raden"] = { 3, 3, 4, 631 },
			["Sheerwill|pagle"] = { 3, 3, 18, 416 },
			["Cconsequence|raden"] = { 4, 1, 46, 548 },
			["Jujubeanz|raden"] = { 4, 1, 21, 558 },
			["Dabddaddy|raden"] = { 3, 1, 24, 366 },
			["Donceno|nazgrim"] = { 0, 4, -36, 718 },
			["Igothis|galakras"] = { 0, 4, -36, 584 },
			["Mòónfirebeam|raden"] = { 3, 1, 8, 367 },
			["Garnaby|pagle"] = { 1, 2, 0, 671 },
			["Judaahh|arugal-au"] = { 1, 2, 6, 478 },
			["Nf|raden"] = { 2, 1, 15, 699 },
			["Pablosanchez|raden"] = { 2, 1, 17, 584 },
			["Saintarmor|pagle"] = { 1, 2, -7, 661 },
			["Dorsil|galakras"] = { 1, 1, -8, 529 },
			["Livingsteak|galakras"] = { 0, 2, -6, 404 },
			["Aalterego|pagle"] = { 0, 1, -13, 45 },
			["Apechamp|raden"] = { 0, 1, -12, 675 },
			["Wongers|raden"] = { 0, 1, -11, 675 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fctry|raden"] = { 25, 24, 28, 549 },
			["Rëyy|raden"] = { 25, 24, 78, 548 },
			["Äñtòñçhígûrh|raden"] = { 23, 19, -43, 563 },
			["Virtuoso|raden"] = { 23, 19, -43, 566 },
			["Pisch|arugal-au"] = { 12, 23, -165, 313 },
			["Sifus|pagle"] = { 12, 23, -117, 224 },
			["Atreyuz|galakras"] = { 18, 16, 34, 647 },
			["Dankenbrew|lei-shen"] = { 18, 16, 32, 648 },
			["Guanyîn|raden"] = { 11, 16, -51, 480 },
			["Radendznuts|raden"] = { 11, 16, -40, 477 },
			["Fingrplay|raden"] = { 6, 18, 115, 498 },
			["Aleves|pagle"] = { 19, 2, 313, 462 },
			["Sponsorx|raden"] = { 13, 8, 594, 706 },
			["Ecafkcufhi|raden"] = { 8, 12, -41, 764 },
			["Roach|raden"] = { 8, 12, -42, 779 },
			["Drzynphd|raden"] = { 16, 3, -32, 692 },
			["Teatable|raden"] = { 16, 3, -32, 691 },
			["Champmage|raden"] = { 9, 5, 22, 706 },
			["Fabermors|pagle"] = { 2, 12, -27, 404 },
			["Sandbunny|pagle"] = { 12, 2, 80, 572 },
			["Tigrexwp|raden"] = { 12, 2, 44, 570 },
			["Nilio|raden"] = { 4, 9, 14, 497 },
			["Bbqwingz|raden"] = { 4, 7, 17, 584 },
			["Codiplay|pagle"] = { 4, 7, -52, 584 },
			["Echodotx|raden"] = { 5, 6, 22, 676 },
			["Gelonad|raden"] = { 5, 6, 77, 677 },
			["Imperïa|pagle"] = { 7, 4, 5, 785 },
			["Vseraphim|immerseus"] = { 7, 4, 5, 784 },
			["Dabddaddy|raden"] = { 4, 6, 11, 366 },
			["Tharealnerds|pagle"] = { 7, 3, 17, 612 },
			["Apechamp|raden"] = { 4, 4, 24, 675 },
			["Cnty|pagle"] = { 0, 8, 0, 764 },
			["Sashastorm|pagle"] = { 1, 7, 7, 45 },
			["Sombodee|pagle"] = { 2, 6, -39, 827 },
			["Wowamazingcc|raden"] = { 2, 6, -42, 825 },
			["Drogon|immerseus"] = { 4, 3, 11, 638 },
			["Møonxz|raden"] = { 3, 4, 2, 404 },
			["Tamerak|raden"] = { 3, 4, 3, 806 },
			["Bamboi|pagle"] = { 2, 4, 3, 795 },
			["Buckup|pagle"] = { 3, 3, -2, 632 },
			["Cconsequence|raden"] = { 5, 1, 61, 548 },
			["Hifukface|raden"] = { 3, 3, 4, 631 },
			["Horniaf|pagle"] = { 2, 4, 2, 794 },
			["Sheerwill|pagle"] = { 3, 3, 18, 416 },
			["Jujubeanz|raden"] = { 4, 1, 21, 558 },
			["Mòónfirebeam|raden"] = { 4, 1, 20, 367 },
			["Donceno|nazgrim"] = { 0, 4, -36, 718 },
			["Euspy|raden"] = { 4, 0, 90, 909 },
			["Igothis|galakras"] = { 0, 4, -36, 584 },
			["Rettek|raden"] = { 0, 4, 0, 836 },
			["Dankenshroom|lei-shen"] = { 3, 0, 22, 1129 },
			["Garnaby|pagle"] = { 1, 2, 0, 671 },
			["Judaahh|arugal-au"] = { 1, 2, 6, 478 },
			["Nf|raden"] = { 2, 1, 15, 699 },
			["Pablosanchez|raden"] = { 2, 1, 17, 584 },
			["Saintarmor|pagle"] = { 1, 2, -7, 661 },
			["Carnilumen|pagle"] = { 0, 2, -6, 764 },
			["Dorsil|galakras"] = { 1, 1, -8, 529 },
			["Jumpercablez|raden"] = { 0, 2, -27, 755 },
			["Livingsteak|galakras"] = { 0, 2, -6, 404 },
			["Plumxo|raden"] = { 2, 0, 20, 874 },
			["Terentino|raden"] = { 2, 0, 36, 857 },
			["Aalterego|pagle"] = { 0, 1, -13, 45 },
			["Dankorbs|pagle"] = { 0, 1, -15, 953 },
			["Electabuzz|raden"] = { 1, 0, 8, 852 },
			["Hifvckface|raden"] = { 1, 0, 7, 894 },
			["Lôukî|pagle"] = { 0, 1, -3, 1178 },
			["Wongers|raden"] = { 0, 1, -11, 675 },
		},
	},
}

