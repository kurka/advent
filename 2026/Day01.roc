Day01 :: [].{

	solve : Str -> { part_a : Str, part_b : Str }
	solve = |raw_input| {
		input = parse_input(raw_input)
		{
			part_a: solve_part_a(input).to_str(),
			part_b: solve_part_b(input).to_str(),
		}
	}

	parse_input = |input| {
		input.split_on("\n")
			.keep_oks(I64.from_str)
	}

	solve_parts = |input, cmp_fn| input
		.fold(
			Dict.empty(),
			|counts, id| counts.update(
				id,
				|existing| match existing {
					Err(Missing) => Ok(1)
					Ok(count) => Ok(count + 1)
				},
			),
		)
		.to_list()
		.sort_by(cmp_fn)
		.take_first(3)
		.fold(1, |product, (k, _v)| product * k)

	solve_part_a = |input| solve_parts(input, |(_k, v)| -v)

	solve_part_b = |input| solve_parts(input, |(_k, v)| v)
}

expect {
	sample =
		\\57
		\\57
		\\55
		\\57
		\\76
		\\78
		\\57
		\\45
		\\43
		\\78
		\\43
		\\76
		\\43
		\\78
		\\57
		\\45
		\\57
		\\76
		\\43
		\\43
		\\76

	input = Day01.parse_input(sample)

	Day01.solve_part_a(input) == 186276 and Day01.solve_part_b(input) == 193050
}
