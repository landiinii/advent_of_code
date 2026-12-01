use std::fs;
use std::process;

fn main() {
    let raw = read_input("input.txt");
    let lines: Vec<&str> = raw.lines().collect();

    println!("Part 1: {}", part1(&lines));
    // println!("Part 2: {}", part2(&lines));
}

fn part1(input: &[&str]) -> i64 {
    let _ = input;
    0
}

fn part2(input: &[&str]) -> i64 {
    let _ = input;
    0
}

fn read_input(filename: &str) -> String {
    let contents = fs::read_to_string(filename).unwrap_or_else(|err| {
        eprintln!("Error reading {filename}: {err}");
        process::exit(1);
    });

    if contents.trim().is_empty() {
        eprintln!("Input file is empty");
        process::exit(1);
    }

    contents
}

#[cfg(test)]
mod tests {
    use super::*;

    const EXPECTED_PART1: i64 = 0;
    const EXPECTED_PART2: i64 = 0;

    #[test]
    fn test_part1() {
        let raw = read_input("test.txt");
        let lines: Vec<&str> = raw.lines().collect();
        assert_eq!(part1(&lines), EXPECTED_PART1);
    }

    #[test]
    #[ignore]
    fn test_part2() {
        let raw = read_input("test.txt");
        let lines: Vec<&str> = raw.lines().collect();
        assert_eq!(part2(&lines), EXPECTED_PART2);
    }
}
