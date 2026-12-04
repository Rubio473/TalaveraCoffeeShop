use std::io::{self, Write};
fn leer(mensaje: &str, max: i64) -> i64 {
    loop {
        print!("{}", mensaje);
        io::stdout().flush().unwrap();
        let mut texto = String::new();
        if io::stdin().read_line(&mut texto).unwrap() == 0 { std::process::exit(0); }
        if let Ok(n) = texto.trim().parse::<i64>() {
            if n >= 0 && n <= max { return n; }
        }
        println!("Revisa el valor.");
    }
}
fn unitario(precio: i64, descuento: i64, impuesto: i64) -> i64 {
    let base = (precio * (100 - descuento) + 50) / 100;
    (base * (100 + impuesto) + 50) / 100
}
fn main() {
    let descuento = leer("Descuento %: ",100);
    let impuesto = leer("Impuesto %: ",100);
    let mut total = 0i64;
    loop {
        let cantidad = leer("Cantidad (0 para terminar): ",100000);
        if cantidad == 0 { break; }
        let precio = leer("Precio unitario en centavos: ",100000000);
        total = total.checked_add(unitario(precio, descuento, impuesto) * cantidad).expect("Total demasiado grande");
    }
    println!("Total: ${}.{:02}", total / 100, total % 100);
}
