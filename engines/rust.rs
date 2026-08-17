use std::io::{self, Read};

fn main() {
    let mut input = String::new(); io::stdin().read_to_string(&mut input).unwrap();
    let compact = input.replace(' ', "");
    let value = extract(&compact, "value");
    let op = extract(&compact, "op");
    let output = match (op.as_deref(), value) {
        (Some("echo"), Some(v)) => format!(r#"{{"ok":true,"engine":"rust","value":"{}"}}"#, v),
        (Some("reverse"), Some(v)) => format!(r#"{{"ok":true,"engine":"rust","value":"{}"}}"#, v.chars().rev().collect::<String>()),
        (Some("error"), _) => r#"{"ok":false,"engine":"rust","error":"requested_error"}"#.to_string(),
        _ => r#"{"ok":false,"engine":"rust","error":"unsupported_operation"}"#.to_string(),
    }; println!("{}", output);
}

fn extract(input: &str, key: &str) -> Option<String> { let marker = format!("\"{}\":\"", key); let start = input.find(&marker)? + marker.len(); let end = input[start..].find('"')? + start; Some(input[start..end].replace("\\\"", "\"")) }
