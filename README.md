# Typst Documents for Wildlife Writing on the San Juan National Forest, Columbine Ranger District

This repository has typst templates for the San Juan National Forest, Columbine Ranger District. These templates are made to be used as quarto extensions.

## How to use

After creating a quarto project, to add the extension to your project, in the root of your project run:

```bash
quarto add fs-mschmidty/typst-templates/fs-base-doc
```

And then to use it in a quarto document:

```yaml
title: Title
format:
  fs-base-doc-typst:
    df-print: kable
    h-font: "Public Sans"
    b-font: "Public Sans"
    section-numbering: 1.1.1
```

All templates were made to with `quarto create extension format:typst` so most of the formatting can be overwritten with default quarto typst yaml inputs.
