Overview
========

A simple example of a rust_test target having a data dependency on a
rust_binary target and running that binary as part of the test.

Also includes an example of an sh_test target having dependencies on both a
rust_binary and a rust_test target and running them as part of the sh_test.

The rust_test target is in [hello_itest](hello_itest).

The the sh_test target is in [hello_shtest](hello_shtest).

Example things you can do in this repository:

```sh
$ bazel run //hello_world
$ bazel test //hello_itest
$ bazel test //hello_shtest
$ bazel test //...
```
