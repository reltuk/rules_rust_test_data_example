use std::env;
use std::process::Command;
use runfiles::{Runfiles, rlocation};

#[test]
fn test_greeting() {
    // The rust_test target which this test is a part of
    // has a data dependency on the hello_world target.
    // The built artifact of the hello_world target will
    // be in our runfiles.
    //
    // Use the runfiles manifest to find the hello_world binary.
    let r = Runfiles::create().unwrap();

    // We can hardcode the path based on the target and our repository.
    let path = rlocation!(r, "_main/hello_world/hello_world").expect("Failed to locate hello_world binary");

    // Run the binary and assert it outputs what we think it should.
    let output = Command::new(path).output().expect("Failed to run hello_world binary");
    assert_eq!("Hello world\n".as_bytes().to_vec(), output.stdout);

    // We could have also gotten the runfiles path to the hello_world binary
    // from integration with `rlocationpath` in bazel.
    // Our target passes this as an environment variable, which we can
    // observe here.
    assert_eq!("_main/hello_world/hello_world", std::env::var("HELLO_WORLD_RLOC").expect("HELLO_WORLD_RLOC should be set"));
}
