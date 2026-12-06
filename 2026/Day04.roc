
Day04 :: [].{

	solve : Str -> { part_a : Str, part_b : Str }
	solve = |raw_input| {
		input = parse_input(raw_input)
		{
			part_a: solve_part_a(input).to_str(),
			part_b: solve_part_b(input).to_str(),
		}
	}

	parse_input = |input|
		input.split_on("\n").map(
			|line|
				line.to_utf8().map(
					|c|
						match c {
							'r' => Red
							'o' => Orange
							'y' => Yellow
							'g' => Green
							'b' => Blue
							'v' => Violet
							'?' => Question
							_ => crash "invalid color"

						},
				),
		)

	solve_parts = |input| input.map(
		|line| {
			final_patterns = line.fold_with_index(
				[],
				|patterns, char, idx| {
					valid_patterns = patterns.keep_oks(
						|(pattern, pos)| {
							pat = pattern.get(pos).ok_or(Question)
							if pat == char or pat == Question or char == Question {
								updated_pattern = if pat == Question {
									pattern.set(pos, char).ok_or([Question])
								} else {
									pattern
								}
								Ok((updated_pattern, (pos + 1).mod_by(pattern.len())))
							} else {
								Err(BadPattern)
							}
						},
					)

					valid_patterns.append((line.take_first(idx + 1), 0))
				},
			)
			final_patterns.map(|(l, _p)| l.len()).min().ok_or(0)
		},
	).sum()

	solve_part_a = solve_parts
	solve_part_b = |input| solve_parts([input.join()])
}

expect {
	sample1 =
		\\rgbrgbrgbr
		\\?rv
		\\o??v???y
		\\??bg?v??
		\\??b?????
		\\???

	sample2 =
		\\rro??
		\\?g
		\\?g???
		\\??r?????
		\\??g?
		\\??
		\\yy?v?o
		\\???v
		\\b?g??
		\\?y??v?or
		\\????r?o
		\\??
		\\?????
		\\?r??v?r

	input1 = Day04.parse_input(sample1)
	input2 = Day04.parse_input(sample2)

	Day04.solve_part_a(input1) == 16 and Day04.solve_part_b(input2) == 16
}
