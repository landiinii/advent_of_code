use std::fs;
use std::process;
use std::collections::HashMap;

fn main() {
    let raw = read_input("input.txt");
    let lines: Vec<&str> = raw.lines().collect();

    println!("Part 1: {}", part1(&lines));
    println!("Part 2: {}", part2(&lines));
}

fn part1(input: &[&str]) -> i64 {
    let mut counts: HashMap<i64, i64> = HashMap::new();
    for line in input {
        let num: i64 = line.parse().unwrap();
        *counts.entry(num).or_insert(1) += 1;
    }
    let mut pairs: Vec<_> = counts.iter().collect();
    pairs.sort_by(|a, b| b.1.cmp(a.1));
    pairs.iter().take(3).map(|&(k, _)| *k).product()
}

fn part2(input: &[&str]) -> i64 {
    let mut counts: HashMap<i64, i64> = HashMap::new();
    for line in input {
        let num: i64 = line.parse().unwrap();
        *counts.entry(num).or_insert(1) += 1;
    }
    let mut pairs: Vec<_> = counts.iter().collect();
    pairs.sort_by(|a, b| a.1.cmp(b.1));
    pairs.iter().take(3).map(|&(k, _)| *k).product()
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

    const EXPECTED_PART1: i64 = 186276;
    const EXPECTED_PART2: i64 = 193050;

    #[test]
    fn test_part1() {
        let raw = read_input("test.txt");
        let lines: Vec<&str> = raw.lines().collect();
        assert_eq!(part1(&lines), EXPECTED_PART1);
    }

    #[test]
    fn test_part2() {
        let raw = read_input("test.txt");
        let lines: Vec<&str> = raw.lines().collect();
        assert_eq!(part2(&lines), EXPECTED_PART2);
    }
}
