## Installing Insite

Insite can be installed from a terminal, or built manually.

### Windows

Paste the following into a PowerShell terminal:

```sh
irm https://raw.githubusercontent.com/ktechydle/insite/refs/heads/main/install.ps1 | iex
```

This will install Insite and add it to your system PATH. 

### Linux & MacOS

Paste the following into a terminal:

```sh
curl -fsSL https://raw.githubusercontent.com/ktechhydle/insite/refs/heads/main/install.sh | bash
```

This will install Insite at `~/.local/bin`.

### Compiling Insite Yourself

Create a clone of the GitHub repository and `cd` into it:

```sh
git clone https://github.com/ktechhydle/insite.git && cd insite/
```

*Make sure you have the [Rust compiler](https://rust-lang.org/tools/install/) and Cargo package manager installed.*

Build the executable with `cargo`:

```sh
cargo build --release 
```

The executable will then be available at `target/release/insite`.

### Using `insite`

The `insite` command is how sites are built, tested, and ran.

To build a site, use:

```sh
insite build
```

To build a site into a specified path, use:

```sh
insite build --release <PATH>
```

To develop a site and start a webserver, use:

```sh
insite dev
```

To check the version of Insite installed, use:

```sh
insite --version
```
