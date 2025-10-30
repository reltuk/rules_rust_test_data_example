use std::process::Command;
use runfiles::{Runfiles, rlocation};

#[test]
fn test_greeting() {
    let r = Runfiles::create().unwrap();
    let path = rlocation!(r, "_main/hello_world/hello_world").expect("Failed to locate hello_world binary");
    let output = Command::new(path).output().expect("Failed to run hello_world binary");
    assert_eq!("Hello world\n".as_bytes().to_vec(), output.stdout);
}
