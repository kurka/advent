Day03 :: [].{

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
					|char| match char {
						'#' => Tree
						_ => Ground
					},
				),
		)

	solve_parts = |grid, find_rects| {
		rows = grid.len()
		cols = grid.get(0).ok_or([]).len()
		(0..<rows).iter().fold(
			0,
			|rects, row| {
				rects + (0..<cols).iter().fold(
					0,
					|row_rects, col| {
						row_rects + find_rects(grid, row, col)
					},
				)
			},
		)
	}

	find_rects_aligned = |grid, row, col| {
		cols = grid.get(0).ok_or([]).len()
		match get_cell(grid, row, col) {
			Ground => 0
			Tree => {
				rights = (col + 1..<cols).iter().keep_if(|c| get_cell(grid, row, c) == Tree) |> List.from_iter
				rights.fold(
					0,
					|rects, c|
						rects +
							if (get_cell(grid, row + (c - col), c) == Tree
								and get_cell(grid, row + (c - col), col) == Tree) 1 else 0,
				)
			}
		}
	}

	find_rects_rotated = |grid, row, col| {
		rows = grid.len()
		cols = grid.get(0).ok_or([]).len()
		match get_cell(grid, row, col) {
			Ground => 0
			Tree => {
				others = List.from_iter((row..<rows).iter()).join_map(
					|r| List.from_iter((col + 1..<cols).iter()).keep_oks(
						|c| if get_cell(grid, r, c) == Tree {
							Ok((r, c))
						} else {
							Err({})
						},
					),
				)
				others.fold(
					0,
					|rects, (r, c)| {
						dc = c - col
						dr = r - row
						rects +
							if (!col.minus_overflows(dr)
								and get_cell(grid, row + dc, col - dr) == Tree
								and get_cell(grid, row + dc + dr, c - dr) == Tree) 1 else 0
					},

				)
			}
		}
	}

	get_cell = |grid, row, col| grid.get(row).ok_or([]).get(col).ok_or(Ground)

	solve_part_a = |grid| solve_parts(grid, find_rects_aligned)
	solve_part_b = |grid| solve_parts(grid, find_rects_rotated)
}

expect {
	sample1 =
		\\#...#
		\\.....
		\\.....
		\\.....
		\\#...#

	sample2 =
		\\.#..#
		\\.....
		\\.....
		\\.#..#
		\\.....

	sample3 =
		\\.....
		\\.....
		\\.##..
		\\.##..
		\\.....

	sample4 =
		\\#.###
		\\.##.#
		\\##.##
		\\.#.#.
		\\.##.#

	sample5 =
		\\#..#
		\\.##.
		\\.##.
		\\#..#

	sample6 =
		\\#...#
		\\.....
		\\..#.#
		\\.....
		\\#.#.#

	sample7 =
		\\#...#..
		\\.......
		\\..#...#
		\\.......
		\\#...#..
		\\.......
		\\..#...#

	sample8 =
		\\.##..
		\\.##.#
		\\.....
		\\#.##.
		\\..##.

	sample9 =
		\\#.#.#
		\\.....
		\\#.#.#
		\\.....
		\\#.#.#

	sample10 =
		\\#####
		\\#####
		\\#####
		\\#####
		\\#####

	sample11 =
		\\#...#
		\\.....
		\\.....
		\\.....
		\\#...#

	sample12 =
		\\.#...
		\\....#
		\\.....
		\\#....
		\\...#.

	sample13 =
		\\..#..
		\\.....
		\\#...#
		\\.....
		\\..#..

	sample14 =
		\\....#..
		\\.......
		\\#......
		\\.......
		\\......#
		\\.......
		\\..#....

	sample15 =
		\\#..#..#
		\\.......
		\\.......
		\\#..#..#
		\\.......
		\\.......
		\\#..#..#

	sample16 =
		\\..#....
		\\....#..
		\\.#....#
		\\...#...
		\\#....#.
		\\..#....
		\\....#..

	sample17 =
		\\#.###
		\\.##.#
		\\##.##
		\\.#.#.
		\\.##.#

	sample18 =
		\\#######
		\\#######
		\\#######
		\\#######
		\\#######
		\\#######
		\\#######

	input1 = Day03.parse_input(sample1)
	input2 = Day03.parse_input(sample2)
	input3 = Day03.parse_input(sample3)
	input4 = Day03.parse_input(sample4)
	input5 = Day03.parse_input(sample5)
	input6 = Day03.parse_input(sample6)
	input7 = Day03.parse_input(sample7)
	input8 = Day03.parse_input(sample8)
	input9 = Day03.parse_input(sample9)
	input10 = Day03.parse_input(sample10)
	input11 = Day03.parse_input(sample11)
	input12 = Day03.parse_input(sample12)
	input13 = Day03.parse_input(sample13)
	input14 = Day03.parse_input(sample14)
	input15 = Day03.parse_input(sample15)
	input16 = Day03.parse_input(sample16)
	input17 = Day03.parse_input(sample17)
	input18 = Day03.parse_input(sample18)

	dbg Day03.solve_part_b(input11)
	Day03.solve_part_a(input1) == 1
		and Day03.solve_part_a(input2) == 1
		and Day03.solve_part_a(input3) == 1
		and Day03.solve_part_a(input4) == 1
		and Day03.solve_part_a(input5) == 2
		and Day03.solve_part_a(input6) == 2
		and Day03.solve_part_a(input7) == 2
		and Day03.solve_part_a(input8) == 2
		and Day03.solve_part_a(input9) == 5
		and Day03.solve_part_a(input10) == 30
		and Day03.solve_part_b(input11) == 1
		and Day03.solve_part_b(input12) == 1
		and Day03.solve_part_b(input13) == 1
		and Day03.solve_part_b(input14) == 1
		and Day03.solve_part_b(input15) == 6
		and Day03.solve_part_b(input16) == 6
		and Day03.solve_part_b(input17) == 5
		and Day03.solve_part_b(input18) == 196
}
