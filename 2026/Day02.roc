
Day02 :: [].{

	solve : Str -> { part_a : Str, part_b : Str }
	solve = |raw_input| {
		input = parse_input(raw_input)
		{
			part_a: solve_part_a(input).to_str(),
			part_b: solve_part_b(input).to_str(),
		}
	}

	parse_input = |input| {
		input.trim().to_utf8().map(
			|c| match c {
				'r' => Red
				'o' => Orange
				'y' => Yellow
				'g' => Green
				'b' => Blue
				'v' => Violet
				_ => crash "invalid color"
			},
		)
	}

	solve_part_a = |input| {
		dists = Dict.from_list([(Red, 0), (Orange, 1), (Yellow, 2), (Green, 3), (Blue, 4), (Violet, 5)])
		loop = dists.len()
		(_final_color, total_dist) = input.fold(
			(Red, 0),
			|(cur_color, cur_dist), color| {
				step = U64.mod_by((loop + dists.get(color).ok_or(0)
					- dists.get(cur_color).ok_or(0) - 1), loop) + 1
				(color, cur_dist + step)
			},
		)
		total_dist
	}

	solve_part_b = |input| {
		counter = input.fold(
			Dict.empty(),
			|counts, dir| counts.update(
				dir,
				|existing| match existing {
					Err(Missing) => Ok(1)
					Ok(count) => Ok(count + 1)
				},
			),
		)

		solve_part_a([Red, Violet, Blue, Green, Yellow, Orange].keep_if(|color| counter.get(color).is_ok()))
			+ counter.fold(
				0,
				|loops, _color, qty| loops + if qty > 1 {
					6 * (qty - 1)
				} else 0,
			)
	}
}

expect {
	input1 = Day02.parse_input("obbvb")
	input2 = Day02.parse_input("roygbv")
	input3 = Day02.parse_input("vbgyor")
	input4 = Day02.parse_input("vvvvvv")

	input5 = Day02.parse_input("rybryb")
	input6 = Day02.parse_input("vrvbvg")
	input7 = Day02.parse_input("groovyyoyo")
	input8 = Day02.parse_input("roygbvroygbvroygbv")

	Day02.solve_part_a(input1) == 16
		and Day02.solve_part_a(input2) == 11
		and Day02.solve_part_a(input3) == 30
		and Day02.solve_part_a(input4) == 35
		and Day02.solve_part_b(input5) == 32
		and Day02.solve_part_b(input6) == 33
		and Day02.solve_part_b(input7) == 55
		and Day02.solve_part_b(input8) == 103
}
