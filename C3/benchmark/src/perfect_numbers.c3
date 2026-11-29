module benchmark::perfect_numbers;

import std::collections::list;


fn bool is_perfect(int n)
{
	if (n <= 1)
	{
		return false;
	}

	int sum = 0;
	for (int i = 1; i <= n / 2; i++)
	{
		if (n % i == 0)
		{
			sum += i;
		}
	}

	return sum == n;
}


fn List{int} perfect_numbers(int limit)
{
	List{int} perfects;
	for (int i = 2; i <= limit; i++)
	{
		if (is_perfect(i))
		{
			perfects.push(i);
		}
	}
	return perfects;
}


// Testing the perfect number functions
fn void t_is_perfect() @test
{
	assert(is_perfect(6) == true);
	assert(is_perfect(28) == true);
	assert(is_perfect(496) == true);
	assert(is_perfect(8128) == true);
	assert(is_perfect(2) == false);
	assert(is_perfect(12) == false);
	assert(is_perfect(97) == false);
}

fn void t_perfect_numbers() @test
{
	List{int} perfects = perfect_numbers(10000);
	defer perfects.free();
	assert(perfects.len() == 4);
	assert(perfects[0] == 6);
	assert(perfects[1] == 28);
	assert(perfects[2] == 496);
	assert(perfects[3] == 8128);
}

// benchmarking the perfect number functions
fn void benchmark_perfect_numbers() @benchmark
{
	List{int} perfects = perfect_numbers(1000);
	defer perfects.free();
}