use std::io;

fn main() {
    let mut input = String::new();

    println!("Enter the first number:");
    io::stdin().read_line(&mut input).unwrap();
    let a: f64 = input.trim().parse().unwrap();

    input.clear();

    println!("Enter the operator(+,-,*,/):")
    io::stdin().read_line(&mut input).unwrap();
    let op = input.trim().to_string();

    input.clear();

    println!("Enter the second number:");
    io::stdin().read_line(&mut input).unwrap();
    let b: f64 = input.trim().parse().unwrap();

    let result = match op.as_str() {
        "+" => a + b,
        "-" => a - b,
        "*" => a * b,
        "/" => {
            if b == 0.0 {
                println!("Cannot divide by zero!");
                return;
            }
            a / b
        }
        _ => {
            println!("Invalid operator!");
            retun;
        }
    };
    println!("Result: {}", result);
}