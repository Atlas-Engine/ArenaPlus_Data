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

ns.ACTIVITY_BY_REGION["eu"] = {
	built = 1797051632,
	builtText = "2026-12-12 12:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 348 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 348 },
			["Karnex|shekzeer"] = { 1, 1, 0, 348 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 348 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 348 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Камбрес|flamegor"] = { 13, 13, 133, 528 },
			["Ягаа|flamegor"] = { 13, 13, 133, 528 },
			["Tastemydmg|shekzeer"] = { 4, 10, -33, 559 },
			["Tyralíon|shekzeer"] = { 4, 10, -33, 557 },
			["Missisclone|shekzeer"] = { 9, 4, 52, 584 },
			["Bobbysta|auberdine"] = { 6, 6, 2, 602 },
			["Commitment|shekzeer"] = { 9, 1, 62, 373 },
			["Hapless|everlook"] = { 5, 4, 14, 442 },
			["Lemurians|garalon"] = { 2, 7, -30, 650 },
			["Ngmi|shekzeer"] = { 7, 2, -2, 528 },
			["Plåýßøt|shekzeer"] = { 7, 2, -2, 528 },
			["Seera|shekzeer"] = { 5, 4, 11, 676 },
			["Sharral|norushen"] = { 5, 4, 9, 680 },
			["Sírpressheal|auberdine"] = { 5, 4, 23, 441 },
			["Ceendare|auberdine"] = { 0, 8, -10, 710 },
			["Thepríest|mirage-raceway"] = { 5, 3, 29, 460 },
			["Umbrás|auberdine"] = { 5, 3, 61, 602 },
			["Прокнула|flamegor"] = { 8, 0, 29, 708 },
			["Cherryontop|shekzeer"] = { 4, 3, 39, 528 },
			["Smashbangz|shekzeer"] = { 4, 3, 62, 494 },
			["Bachna|shekzeer"] = { 2, 3, 16, 587 },
			["Ineo|shekzeer"] = { 2, 3, -4, 621 },
			["Bàdcát|auberdine"] = { 1, 3, -5, 643 },
			["Huanita|shekzeer"] = { 2, 2, -1, 578 },
			["Tackiella|shekzeer"] = { 2, 2, -1, 578 },
			["Савона|flamegor"] = { 1, 3, -21, 635 },
			["Хишнык|flamegor"] = { 2, 2, 20, 528 },
			["Betix|shekzeer"] = { 0, 3, -13, 407 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 348 },
			["Ruzha|shekzeer"] = { 2, 1, -5, 493 },
			["Ябо|flamegor"] = { 2, 1, 20, 708 },
			["Cavitonnee|everlook"] = { 2, 0, 11, 429 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 348 },
			["Fiftyzen|everlook"] = { 2, 0, 11, 429 },
			["Gódx|shekzeer"] = { 1, 1, -3, 508 },
			["Jrabbit|shekzeer"] = { 0, 2, -7, 507 },
			["Karnex|shekzeer"] = { 1, 1, 0, 348 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 412 },
			["Liajin|shekzeer"] = { 1, 1, 3, 507 },
			["Mists|shekzeer"] = { 2, 0, 4, 592 },
			["Sangore|auberdine"] = { 0, 2, -6, 708 },
			["Tenex|norushen"] = { 0, 2, -2, 408 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 708 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 348 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 348 },
			["Knouckouds|auberdine"] = { 0, 1, -8, 446 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 1, 634 },
			["Vercettixx|shekzeer"] = { 1, 0, 3, 634 },
			["Woodsboro|auberdine"] = { 0, 1, -8, 447 },
		},
		[2] = {
			["Kream|shekzeer"] = { 0, 1, 0, 708 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Камбрес|flamegor"] = { 13, 13, 133, 528 },
			["Ягаа|flamegor"] = { 13, 13, 133, 528 },
			["Tastemydmg|shekzeer"] = { 4, 10, -33, 559 },
			["Tyralíon|shekzeer"] = { 4, 10, -33, 557 },
			["Missisclone|shekzeer"] = { 9, 4, 52, 584 },
			["Bobbysta|auberdine"] = { 6, 6, 2, 602 },
			["Commitment|shekzeer"] = { 9, 1, 62, 373 },
			["Hapless|everlook"] = { 5, 4, 14, 442 },
			["Lemurians|garalon"] = { 2, 7, -30, 650 },
			["Ngmi|shekzeer"] = { 7, 2, -2, 528 },
			["Plåýßøt|shekzeer"] = { 7, 2, -2, 528 },
			["Seera|shekzeer"] = { 5, 4, 11, 676 },
			["Sharral|norushen"] = { 5, 4, 9, 680 },
			["Sírpressheal|auberdine"] = { 5, 4, 23, 441 },
			["Ceendare|auberdine"] = { 0, 8, -10, 710 },
			["Thepríest|mirage-raceway"] = { 5, 3, 29, 460 },
			["Umbrás|auberdine"] = { 5, 3, 61, 602 },
			["Прокнула|flamegor"] = { 8, 0, 29, 708 },
			["Шаманнутая|flamegor"] = { 8, 0, 32, 783 },
			["Cherryontop|shekzeer"] = { 4, 3, 39, 528 },
			["Smashbangz|shekzeer"] = { 4, 3, 62, 494 },
			["Bachna|shekzeer"] = { 2, 3, 16, 587 },
			["Ineo|shekzeer"] = { 2, 3, -4, 621 },
			["Angrycubanx|shekzeer"] = { 4, 0, 12, 722 },
			["Bàdcát|auberdine"] = { 1, 3, -5, 643 },
			["Huanita|shekzeer"] = { 2, 2, -1, 578 },
			["Sangore|auberdine"] = { 0, 4, -11, 708 },
			["Tackiella|shekzeer"] = { 2, 2, -1, 578 },
			["Савона|flamegor"] = { 1, 3, -21, 635 },
			["Хишнык|flamegor"] = { 2, 2, 20, 528 },
			["Ябо|flamegor"] = { 2, 2, 20, 708 },
			["Betix|shekzeer"] = { 0, 3, -13, 407 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 348 },
			["Qwanya|shekzeer"] = { 3, 0, 12, 725 },
			["Ruzha|shekzeer"] = { 2, 1, -5, 493 },
			["Cavitonnee|everlook"] = { 2, 0, 11, 429 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 348 },
			["Fiftyzen|everlook"] = { 2, 0, 11, 429 },
			["Gódx|shekzeer"] = { 1, 1, -3, 508 },
			["Jrabbit|shekzeer"] = { 0, 2, -7, 507 },
			["Karnex|shekzeer"] = { 1, 1, 0, 348 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 412 },
			["Liajin|shekzeer"] = { 1, 1, 3, 507 },
			["Mists|shekzeer"] = { 2, 0, 4, 592 },
			["Tenex|norushen"] = { 0, 2, -2, 408 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 708 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 348 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 348 },
			["Knouckouds|auberdine"] = { 0, 1, -8, 446 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 1, 634 },
			["Vercettixx|shekzeer"] = { 1, 0, 3, 634 },
			["Woodsboro|auberdine"] = { 0, 1, -8, 447 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 934 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 906 },
			["Kream|shekzeer"] = { 2, 2, 192, 708 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 935 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 935 },
		},
	},
}

