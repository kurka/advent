app [main!] {
	cli: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst",
}

import cli.Stdout
import cli.Path
import cli.Monotonic
import Day01
import Day02
# import Day03
import Day04
# import Day05
# import Day06
# import Day07
# import Day08
# import Day09
# import Day10
# import Day11
# import Day12

Day : {
	num : Str,
	solve : Str -> { part_a : Str, part_b : Str },
}

Timing : {
	num : Str,
	nanos : U64,
}

main! = |_args| {
	days : List(Day)
	days = [
		{ num: "01", solve: Day01.solve },
		{ num: "02", solve: Day02.solve },
		# { num: "03", solve: Day03.solve },
		{ num: "04", solve: Day04.solve },
		# { num: "05", solve: Day05.solve },
		# { num: "06", solve: Day06.solve },
		# { num: "07", solve: Day07.solve },
		# { num: "08", solve: Day08.solve },
		# { num: "09", solve: Day09.solve },
		# { num: "10", solve: Day10.solve },
		# { num: "11", solve: Day11.solve },
		# { num: "12", solve: Day12.solve },
	]

	var $timings = []

	for { num, solve } in days {
		input_path = Path.Utf8("inputs/${num}.txt")
		raw_input = Path.read_utf8!(input_path)?

		start = Monotonic.now!()
		result = solve(raw_input)
		elapsed = start.elapsed!()

		Stdout.line!("Day ${num}:")?
		Stdout.line!(result.part_a)?
		Stdout.line!(result.part_b)?

		$timings = $timings.append({ num, nanos: elapsed.to_nanos() })
	}

	print_time_analysis!($timings)?
	Ok({})
}

print_time_analysis! : List(Timing) => Try({}, _)
print_time_analysis! = |timings| {
	Stdout.line!("\n\nTime analysis:")?

	var $total_nanos = 0
	for t in timings {
		$total_nanos = $total_nanos + t.nanos
	}

	Stdout.line!("Total: ${format_ms($total_nanos)}ms")?

	for t in timings {
		ms_str = pad_left(format_ms(t.nanos), 8)
		pct_str = pad_left(format_pct(t.nanos, $total_nanos), 6)
		Stdout.line!("Day ${t.num}:\t${ms_str}ms\t${pct_str}%")?
	}

	Ok({})
}

format_ms : U64 -> Str
format_ms = |nanos| {
	micros = nanos // 1_000
	whole = micros // 1_000
	frac = micros % 1_000
	"${whole.to_str()}.${pad_zero(frac, 3)}"
}

format_pct : U64, U64 -> Str
format_pct = |part, total|
	if total == 0 {
		"0.00"
	} else {
		basis_pts = (part * 10_000) // total
		whole = basis_pts // 100
		frac = basis_pts % 100
		"${whole.to_str()}.${pad_zero(frac, 2)}"
	}

pad_zero : U64, U64 -> Str
pad_zero = |n, width| {
	s = n.to_str()
	if s.count_utf8_bytes() >= width {
		s
	} else {
		"${Str.repeat("0", width - s.count_utf8_bytes())}${s}"
	}
}

pad_left : Str, U64 -> Str
pad_left = |s, width|
	if s.count_utf8_bytes() >= width {
		s
	} else {
		"${Str.repeat(" ", width - s.count_utf8_bytes())}${s}"
	}
