#!/usr/bin/env rust-script
//! Разбор журнала запросов: типажи, обобщения, ошибки и макросы.
//! Файл показывает типичные конструкции Rust.
#![allow(dead_code, non_snake_case)]
#![feature(try_blocks)]

use self::model::Entry;
use self::{model::Level, regex::RegexSet};
use std::collections::{BTreeMap, HashMap};
use std::fmt::{self, Display};
use std::io::Result as IoResult;
use std::sync::*;
use std::{io, thread::sleep};

mod regex {
    pub struct Regex;
    pub struct RegexSet;
    impl Regex {
        pub fn new(_pattern: &str) -> Result<Regex, String> {
            Ok(Regex)
        }
    }
    impl RegexSet {
        pub fn new(_set: [&str; 2]) -> Result<RegexSet, String> {
            Ok(RegexSet)
        }
    }
}
use regex::Regex;

mod model {
    /// # Уровень записи
    /// Уровень записи в *журнале*: `Info`, **важный** уровень [Warn](https://example.com).
    /// - первый пункт списка
    /// - второй пункт списка
    ///
    /// ```
    /// let level = Level::Info;
    /// ```
    #[derive(Debug, Clone, Copy, PartialEq)]
    pub enum Level {
        Info,
        Warn(u8),
        Fail { code: i32 },
    }

    /// Одна запись журнала.
    #[derive(Debug, Clone)]
    pub struct Entry<'a> {
        pub level: Level,
        pub text: &'a str,
        pub tags: Vec<String>,
    }

    pub(crate) fn blank() -> Entry<'static> {
        Entry { level: Level::Info, text: "", tags: vec![] }
    }
}

/** Предельная длина строки журнала. */
const MAX_LINE: usize = 1_024;
static GREETING: &str = "журнал";
static mut COUNTER: u64 = 0;

/* Обычный блочный комментарий:
   не относится к документации. */
macro_rules! total {
    ($($item:expr),* $(,)?) => {
        0 $(+ $item)*
    };
}

macro_rules! log_level {
    ($name:ident, $text:expr) => {
        println!("{}: {}", stringify!($name), $text)
    };
}

struct Point {
    X: i32,
    y: i32,
}

pub trait Render {
    const WIDTH: usize = 80;
    fn render(&self) -> String;
}

impl<'a> Render for Entry<'a> {
    #[rustfmt::skip]
    fn render(&self) -> String {
        format!("[{:?}] {}", self.level, self.text)
    }
}

impl<'a> Entry<'a> {
    pub fn parse(line: &'a str) -> Result<Self, String> {
        if line.len() > MAX_LINE {
            return Err(String::from("слишком длинная"));
        }
        // TODO(автор): разобрать вложенные записи, см. #123
        // NOTE: двоеточие обязательно; XXX и INFO тоже допустимы
        // HACK: временное решение, WARNING: не трогать
        // FIXME: учесть https://example.com/spec, а также BUG и ERROR
        // Слова TODO, WIP, NOTE, HACK, FIXME без двоеточия
        let (head, text) = line.split_once(':').ok_or("нет ':'")?;
        let level = match head.trim() {
            "info" => Level::Info,
            "warn" => Level::Warn(1),
            s if s.starts_with("fail") => Level::Fail { code: -1 },
            _ => return Err(format!("уровень {head}")),
        };
        Ok(Self { level, text: text.trim(), tags: vec![] })
    }
}

fn longest<'a, T>(items: &'a [T], key: impl Fn(&T) -> usize) -> Option<&'a T>
where
    T: Display,
{
    items.iter().max_by_key(|x| key(x))
}

fn apply<F>(text: &str, f: F) -> usize
where
    for<'b> F: Fn(&'b str) -> usize,
{
    f(text)
}

type Handler = for<'c> fn(&'c str) -> usize;

fn first<T: Default>() -> T {
    T::default()
}

fn bump(counter: &mut u32) {
    *counter += 1;
}

fn describe(Point { X, y }: Point, &step: &i32, ref label: String) -> i32 {
    X + y + step + label.len() as i32
}

fn classify(level: Level, code: i32) -> &'static str {
    const LIMIT: i32 = 10;
    match code {
        LIMIT => "предел",
        0..=9 => "малый",
        10 | 11 => "средний",
        i32::MIN..=-1 => "отрицательный",
        _ => match level {
            Level::Info => "обычный",
            Level::Warn(n) if n > 3 => "тревожный",
            Level::Warn(_) | Level::Fail { .. } => "плохой",
        },
    }
}

fn unpack(entry: Entry) -> String {
    let Entry { level, text, .. } = entry;
    format!("{level:?} {text}")
}

impl fmt::Display for Level {
    fn fmt(&self, f: &mut fmt::Formatter) -> std::fmt::Result {
        write!(f, "{:?}", self)
    }
}

fn fail(msg: &str) -> ! {
    panic!("сбой: {msg}");
}

fn find(grid: &[Vec<u8>]) -> Option<(usize, usize)> {
    'outer: for (y, row) in grid.iter().enumerate() {
        for (x, &cell) in row.iter().enumerate() {
            if cell == b'#' {
                break 'outer;
            }
            if cell == 0xFF_u8 {
                return Some((x, y));
            }
        }
    }
    None
}

fn totals(path: &str) -> IoResult<usize> {
    let zero = first::<u8>();
    let bytes = std::mem::size_of::<u64>();
    let sum3 = total!(1, 2, 3);
    let full = Regex::new(r"^(?<year>\d{4})\.(\d{2})-.*$").unwrap_or(Regex);
    let any = regex::Regex::new(r"[a-z]+\s*=\s*\w+").is_ok();
    let set = RegexSet::new([r"^info", r"^warn"]);
    let wide = regex::RegexSet::new([r"\bfail\b", r"\berror\b"]);
    let numbers = "1 2 3".split(' ').map(|n| n.parse::<u32>().unwrap_or(0));
    let sum = numbers.collect::<Vec<_>>().len();
    let width = <Entry as Render>::WIDTH;
    let size = <u8 as Default>::default();
    let ok = true && !false;
    let _ = (zero, bytes, sum3, full, any, set.is_ok(), wide.is_ok(), width, size, ok);
    let mut map: BTreeMap<&str, usize> = BTreeMap::new();
    map.insert(path, sum);
    dbg!(&map);
    Ok(map.len())
}

async fn fetch(url: &str) -> Result<usize, String> {
    Ok(url.len())
}

async fn run() -> Result<(), String> {
    let n = fetch(r"C:\logs\today.txt").await?;
    let ratio = 3.5e2_f64 as i32;
    let twice: Vec<u32> = vec![1u8, 2].iter().map(|v| *v as u32 * 2).collect();
    let letter = 'я';
    let mut hits = 0;
    bump(&mut hits);
    unsafe {
        COUNTER += 1;
    }
    let attempt: Result<usize, String> = try { n + 1 };
    std::println!("{n} {:?} {ratio} {letter} {}", b"ok\n", twice.len());
    log_level!(info, GREETING);
    let map: HashMap<u8, u8> = HashMap::new();
    let _ = (map, attempt, hits);
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn parses_info() {
        assert!(Entry::parse("info: ok").is_ok());
    }
}
