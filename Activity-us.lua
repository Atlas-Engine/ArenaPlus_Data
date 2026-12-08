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
	built = 1796756391,
	builtText = "2026-12-08 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Drlovee|benediction"] = { 0, 3, -11, 144 },
			["Euspy|raden"] = { 0, 1, 0, 145 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 2, 3, -28, 226 },
			["Poizøønzx|galakras"] = { 4, 0, 4, 310 },
			["Drlovee|benediction"] = { 0, 3, -11, 144 },
			["Survivorzx|raden"] = { 3, 0, 5, 226 },
			["Euspy|raden"] = { 0, 1, 0, 145 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 301 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 8, 9, 32, 585 },
			["Saintarmor|pagle"] = { 8, 6, 47, 585 },
			["Thughero|raden"] = { 10, 3, 34, 405 },
			["Bdb|pagle"] = { 7, 4, 125, 625 },
			["Shiski|raden"] = { 7, 3, 137, 623 },
			["Guanyîn|raden"] = { 7, 1, 30, 618 },
			["Nebuboom|nazgrim"] = { 7, 1, 25, 459 },
			["Raijinkumax|pagle"] = { 7, 1, 46, 619 },
			["Møønzx|galakras"] = { 2, 5, -45, 226 },
			["Chiokeme|arugal-au"] = { 0, 6, -85, 559 },
			["Nebupeach|nazgrim"] = { 0, 6, -62, 555 },
			["Bigf|arugal-au"] = { 5, 0, 70, 509 },
			["Mòónfirebeam|raden"] = { 5, 0, 44, 510 },
			["Møonxz|raden"] = { 2, 2, 20, 441 },
			["Poizøønzx|galakras"] = { 4, 0, 4, 310 },
			["Skeletonzx|galakras"] = { 3, 1, -3, 301 },
			["Statticmw|arugal-au"] = { 3, 1, 19, 686 },
			["Ynweaver|nazgrim"] = { 4, 0, 40, 585 },
			["Drlovee|benediction"] = { 0, 3, -11, 144 },
			["Nilio|raden"] = { 0, 3, -11, 710 },
			["Survivorzx|raden"] = { 3, 0, 5, 226 },
			["Bdx|raden"] = { 2, 0, 4, 618 },
			["Euspy|raden"] = { 0, 1, 0, 145 },
			["Stattic|arugal-au"] = { 1, 0, 8, 669 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 17, 17, 52, 459 },
			["Atreyuz|galakras"] = { 16, 15, 5, 864 },
			["Dankenbrew|lei-shen"] = { 16, 15, 5, 849 },
			["Slumpbucks|raden"] = { 10, 16, -46, 796 },
			["Flayzr|raden"] = { 10, 9, 165, 903 },
			["Gogo|raden"] = { 5, 14, -54, 839 },
			["Mòónfirebeam|raden"] = { 13, 6, 43, 510 },
			["Reckula|raden"] = { 10, 9, -1, 903 },
			["Sheerwill|pagle"] = { 5, 14, -69, 838 },
			["Iloveyouxx|raden"] = { 9, 9, 56, 765 },
			["Putinga|pagle"] = { 9, 9, 35, 886 },
			["Gelonad|raden"] = { 9, 8, 98, 919 },
			["Lunchmeat|nazgrim"] = { 8, 9, 32, 585 },
			["Pablosanchez|raden"] = { 9, 8, 62, 939 },
			["Thughero|raden"] = { 14, 3, 50, 405 },
			["Guanyîn|raden"] = { 10, 6, -8, 618 },
			["Codiplay|pagle"] = { 8, 6, 10, 751 },
			["Saintarmor|pagle"] = { 8, 6, 47, 585 },
			["Teatable|raden"] = { 14, 0, 22, 792 },
			["Arator|nazgrim"] = { 3, 10, 58, 926 },
			["Drogon|immerseus"] = { 7, 6, 22, 909 },
			["Raijinkumax|pagle"] = { 8, 5, 33, 619 },
			["Tharealnerds|pagle"] = { 7, 6, 24, 908 },
			["Bdb|pagle"] = { 7, 4, 125, 625 },
			["Garnaby|pagle"] = { 3, 8, 31, 768 },
			["Honorbuddy|raden"] = { 11, 0, 18, 894 },
			["Shiski|raden"] = { 7, 3, 137, 623 },
			["Regd|nazgrim"] = { 2, 7, 40, 945 },
			["Stattic|arugal-au"] = { 8, 1, 41, 669 },
			["Ynweaver|nazgrim"] = { 8, 1, 61, 585 },
			["Fingerplay|galakras"] = { 2, 6, 24, 768 },
			["Whisper|raden"] = { 5, 3, 82, 945 },
			["Daddypompum|raden"] = { 3, 4, 55, 738 },
			["Møønzx|galakras"] = { 2, 5, -45, 226 },
			["Spongeboby|pagle"] = { 3, 4, -16, 738 },
			["Chiokeme|arugal-au"] = { 0, 6, -85, 559 },
			["Nebupeach|nazgrim"] = { 0, 6, -62, 555 },
			["Bigf|arugal-au"] = { 5, 0, 70, 509 },
			["Maddlexie|pagle"] = { 2, 3, 7, 1141 },
			["Møonxz|raden"] = { 3, 2, 30, 441 },
			["Sashastorm|pagle"] = { 2, 3, 13, 1434 },
			["Savvy|immerseus"] = { 3, 2, 26, 1044 },
			["Slumpfoo|raden"] = { 2, 3, -10, 1157 },
			["Clomar|nazgrim"] = { 1, 3, -17, 924 },
			["Nilio|raden"] = { 0, 4, -17, 710 },
			["Plumxo|raden"] = { 3, 1, 12, 825 },
			["Poizøønzx|galakras"] = { 4, 0, 4, 310 },
			["Skeletonzx|galakras"] = { 3, 1, -3, 301 },
			["Statticmw|arugal-au"] = { 3, 1, 19, 686 },
			["Terentino|raden"] = { 3, 1, 49, 823 },
			["Drlovee|benediction"] = { 0, 3, -11, 144 },
			["Euspy|raden"] = { 2, 1, 41, 145 },
			["Fíngerplay|galakras"] = { 1, 2, 2, 839 },
			["Mmoöppmmægee|raden"] = { 3, 0, 25, 978 },
			["Radendznuts|raden"] = { 2, 1, -7, 1036 },
			["Survivorzx|raden"] = { 3, 0, 5, 226 },
			["Theweave|raden"] = { 3, 0, 20, 978 },
			["Bdx|raden"] = { 2, 0, 4, 618 },
			["Glinna|raden"] = { 1, 1, 9, 981 },
			["Heydrew|raden"] = { 0, 2, 0, 1125 },
			["Jung|immerseus"] = { 1, 1, 13, 1424 },
			["Protmain|raden"] = { 0, 2, -30, 1195 },
			["Scarykitty|raden"] = { 2, 0, 6, 1196 },
			["Voiddotty|galakras"] = { 0, 2, -4, 726 },
			["Livingsteak|galakras"] = { 0, 1, -3, 746 },
			["Statticdr|arugal-au"] = { 0, 1, -11, 725 },
		},
	},
}

