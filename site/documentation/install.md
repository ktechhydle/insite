## Installing Insite

Create a clone of the GitHub repository:

```sh
git clone https://github.com/ktechhydle/insite.git
```

And `cd` into it.

### Running

Make sure you have the [Rust compiler](https://rust-lang.org/tools/install/) and Cargo package manager installed.

To build a site, use:

```sh
cargo run -- build
```

To build a site into a specified path, use:

```sh
cargo run -- build --release <PATH>
```

To develop a site and start a webserver, use:

```sh
cargo run -- dev
```
