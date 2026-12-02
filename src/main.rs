use std::env;

fn main() {
    let os = env::consts::OS;
    let arch = env::consts::ARCH;

    println!("==========================");
    println!("     Rust System Info");
    println!("==========================");
    println!("Operating System: {}", os);
    println!("Architecture:     {}", arch);
    println!("Rust Version:     {}", env!("CARGO_PKG_VERSION"));
    println!("Hello from Rust!");
}
