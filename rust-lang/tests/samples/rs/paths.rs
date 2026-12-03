use std::io::{self, Read as _};
use std::fs;
use crate::point::Point;

mod point;

const MAX_LEN: usize = 16;
static mut COUNT: u32 = 0;

#[cfg(test)]
#[derive(Debug, PartialEq)]
enum Shape<'a> {
    Circle { r: f64 },
    Named(&'a str),
    Empty,
}

macro_rules! twice {
    ($e:expr) => { $e * 2 };
}

fn read(path: &str) -> io::Result<String> {
    let text = fs::read_to_string(path)?;
    let shape = Shape::Named(&text);
    match shape {
        Shape::Circle { r } if r > 0.0 => return Ok(String::new()),
        Shape::Named(name) => println!("{name}"),
        _ => {}
    }
    'outer: loop {
        break 'outer;
    }
    let p = Point::default();
    let add = |a: i32, b| a + b;
    let v: Vec<u8> = Vec::with_capacity(MAX_LEN);
    Some(twice!(add(1, 2))).map(|n| n.max(0));
    Ok(text.trim().to_owned() + &p.x.to_string() + if v.is_empty() { "" } else { "!" } + &format!("{}", true))
}
