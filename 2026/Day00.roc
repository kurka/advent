Day00 :: [].{

	solve : Str -> { part_a : Str, part_b : Str }
	solve = |raw_input| {
		input = parse_input(raw_input)
		{
			part_a: solve_part_a(input).to_str(),
			part_b: solve_part_b(input).to_str(),
		}
	}

	parse_input = |_input| { foo: 42 }

	solve_part_a = |input| input.foo

	solve_part_b = |_input| 1337
}

expect {
	sample =
		\\Add test input here
		\\

	input = Day00.parse_input(sample)

	Day00.solve_part_a(input) == 42 and Day00.solve_part_b(input) == 1337
}
