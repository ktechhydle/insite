## Configuring Sites

The way a site is built depends on the configuration defined in `insite.toml`. `insite.toml` can specify build information, asset bundling, and compiler flags.

## `build`

`build` configures a site's build settings.

```toml
[build]
name = "my-site"
output = "docs"
create-gitignore = false
```

### Attributes

#### `name` *string, default: ""*

The name of the site.

#### `output` *string, default: "output"*

The build output directory of the site.

#### `create-gitignore` *bool, default: true*

Create a `.gitignore` file and add `build.output` to it.

If the `.gitignore` file already exists, `build.output` is appended to it.

## `resources`

`resources` configures a site's resources.

```toml
[resources]
favicon = "path/to/my/favicon.png"
stylesheet = "path/to/my/stylesheet.css"
assets = ["path/to/an/icon.png", "this/is/an/image.jpeg"]
```

### Attributes

#### `favicon` *string, default: ""*

Path to the site's favicon file. *The favicon is bundled with the site by the compiler.* 

#### `stylesheet` *string, default: ""*

Path to the site's CSS stylesheet file. *The stylesheet is bundled with the site by the compiler.* 

#### `assets` *array, default: []*

An array of files to bundle with the site. *The files are placed in the root directory (`/`) of the site.* 

## `compiler`

`compiler` configures the Insite compiler.

```toml
[compiler]
allow-markdown-html = false
allow-markdown-layout = false
allow-path-appending = false
allow-gfm = true
allow-latex = false
```

### Attributes

#### `allow-markdown-html` *bool, default: false*

Allow HTML inside of markdown content.  

#### `allow-markdown-layout` *bool, default: false*

Allow markdown content to follow the layout of parent elements.

By default, any markdown content is placed in it's own vertical layout (expected behaviour). Enabling `allow-markdown-layout` will disable the layout placement of markdown.

#### `allow-path-appending` *bool, default: false*

Append the `build.name` attribute to assets like favicons and stylesheets. *For better GitHub pages compatibility, set this to `true`*

#### `allow-gfm` *bool, default: true*

Allow the use of [GitHub Flavored Markdown (GFM)](https://github.github.com/gfm/).

#### `allow-latex` *bool, default: false*

Enable the [MathJax library](https://www.mathjax.org/), allowing use of LaTeX expressions in site content.

If enabled, LaTeX expressions like `$x = y$` will render as standard equations.
