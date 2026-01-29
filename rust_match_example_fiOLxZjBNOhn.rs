// Exemplo de uso de match com enums em Rust

#[derive(Debug)]
enum Color {
    Red,
    Green,
    Blue,
    Rgb(u8, u8, u8),
    Hsv(f64, f64, f64),
}

#[derive(Debug)]
enum MessageType {
    Info(String),
    Warning { message: String, code: u32 },
    Error(String),
    Debug,
}

fn describe_color(color: Color) -> String {
    match color {
        Color::Red => String::from("Vermelho"),
        Color::Green => String::from("Verde"),
        Color::Blue => String::from("Azul"),
        Color::Rgb(r, g, b) => format!("RGB: ({}, {}, {})", r, g, b),
        Color::Hsv(h, s, v) => format!("HSV: ({:.1}, {:.1}%, {:.1}%)", h, s * 100.0, v * 100.0),
    }
}

fn describe_message(msg: MessageType) -> String {
    match msg {
        MessageType::Info(text) => format!("[INFO] {}", text),
        MessageType::Warning { message, code } => {
            format!("[WARNING #{}] {}", code, message)
        }
        MessageType::Error(text) => format!("[ERROR] {}", text),
        MessageType::Debug => String::from("[DEBUG] Debug message"),
    }
}

fn main() {
    // Exemplos com Color
    let c1 = Color::Red;
    let c2 = Color::Rgb(255, 128, 0);
    let c3 = Color::Hsv(180.0, 0.5, 0.8);
    
    println!("Cor 1: {}", describe_color(c1));
    println!("Cor 2: {}", describe_color(c2));
    println!("Cor 3: {}", describe_color(c3));
    
    // Exemplos com MessageType
    let m1 = MessageType::Info(String::from("Sistema iniciado"));
    let m2 = MessageType::Warning { 
        message: String::from("Memória baixa"), 
        code: 404 
    };
    let m3 = MessageType::Error(String::from("Arquivo não encontrado"));
    let m4 = MessageType::Debug;
    
    println!("\nMensagem 1: {}", describe_message(m1));
    println!("Mensagem 2: {}", describe_message(m2));
    println!("Mensagem 3: {}", describe_message(m3));
    println!("Mensagem 4: {}", describe_message(m4));
}
