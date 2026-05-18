## OVERVIEW
Chet is a Delphi-based developer tool that translates C header files (`.h`) into Delphi Pascal units (`.pas`) for API bindings. It is used to reduce manual binding work and improve correctness by parsing headers with Clang (`libclang`) instead of regex/manual conversion.

This repository contains:
- A VCL GUI app (`Chet.dproj`) for interactive conversion workflows.
- A console app (`ChetCli.dproj`) for CLI-driven usage.
- A test project (`Tests/ChetTests.dproj`) using DUnitX/TestInsight.
- Vendored dependencies in `Externals/`, especially `NesLib.Clang` and `ScriptStringList`.

There is no database or service backend boundary in this codebase. It is a file-processing/compiler-tooling app.

## PROJECT VARIANTS
- **GUI app (`Chet`)**: VCL front-end (`Form.Main`) for editing project settings, running translation, and viewing messages.
- **CLI app (`ChetCli`)**: console front-end for automation/scripts, reusing core `Chet.*` classes.
- **Tests (`ChetTests`)**: console test runner project using DUnitX (+ TestInsight integration).

## NAMING CONVENTIONS
- Namespaced unit naming is used consistently:
  - Core/domain: `Chet.*` (e.g., `Chet.Project`, `Chet.HeaderTranslator`)
  - UI: `Form.*` (e.g., `Form.Main`, `Form.ScriptHelp`)
- Standard Delphi type/member naming appears in core units:
  - `T*` for classes/types
  - `F*` for fields
- Folder responsibilities are meaningful:
  - `Classes/` = core translation pipeline and data/config model
  - `Forms/` = VCL UI layer
  - `Tests/` = tests
  - `Externals/` = vendored third-party/bundled helper code

## ARCHITECTURE
The app follows a pipeline-centered architecture with frontend orchestration:

1. **Project model/config (`TProject` in `Chet.Project`)**
   - Stores all conversion options, platform library mappings, custom type maps, ignore lists, parser args, and postprocess script.
   - Persists to `.chet` project files.

2. **Translation engine (`THeaderTranslator` in `Chet.HeaderTranslator`)**
   - Uses Clang AST/parsing to analyze C headers.
   - Generates Pascal output in staged phases (intro, uses, platforms, constants/types/functions, implementation).

3. **Output formatting (`TSourceWriter`)**
   - Centralized source emission/indentation/section writing.

4. **Comment conversion strategy (`Chet.CommentWriter`)**
   - Pluggable behavior based on project settings (copy/strip/XmlDoc/PasDoc).

5. **Optional postprocessing (`TFilePostProcessor` + `ScriptStringList`)**
   - Applies script-based rewrite transforms to generated output.

### UI/logic split in practice
- `Form.Main` is a strong orchestrator: it handles user workflow and invokes core classes.
- Heavy parsing/generation logic still lives in `Classes/` units, not visual controls.
- Keep new domain logic in `Classes/` and avoid growing form event handlers with translation internals.

## CODING STYLE
Observed project style to follow:
- Keep domain logic in dedicated `Chet.*` units and use forms as coordination/UI layer.
- Prefer explicit config enums and typed settings over magic literals.
- Reuse `TSourceWriter` for generated code output; do not reintroduce ad-hoc concatenation writers.
- Keep conversion/comment policies model-driven through `TProject` settings.
- Continue namespaced unit naming for new units.

## THIRD-PARTY DEPENDENCIES
### Core runtime dependency
- **Neslib.Clang** (vendored under `Externals/NesLib.Clang`)
  - `Neslib.Clang.Api.pas`: low-level `libclang.dll` API mapping.
  - `Neslib.Clang.pas`: higher-level Delphi wrapper (`TIndex`-centric API surface).
  - Purpose in this project: parsing C headers/AST/diagnostics for accurate translation.
  - Runtime boundary: requires Clang/libclang binaries available (`libclang.dll`).

### Bundled helper
- **ScriptStringList** (`Externals/ScriptStringList.pas`)
  - Script-driven text transformation utility used by `Chet.Postprocessor`.

### Testing stack
- **DUnitX** + **TestInsight**
  - Test framework and IDE test runner integration.

### Explicitly not detected as active dependencies
No evidence in core project code of DevExpress, TMS, VirtualTreeView, FastReport, Indy-heavy networking, or database frameworks.

## RULES FOR AI AGENTS
1. **Do not modify vendored external code unless explicitly asked**:
   - `Externals/NesLib.Clang/*`
   - `Externals/ScriptStringList.pas`
2. **Put new translation/business logic in `Classes/`**, not in `Forms/` event handlers.
3. **Use `TProject` as the source of truth for conversion options**; do not create parallel config stores.
4. **Use existing pipeline components** (`THeaderTranslator`, `TSourceWriter`, comment/postprocess classes) before adding new abstractions.
5. **Maintain namespaced units** (`Chet.*`, `Form.*`) and existing folder boundaries.
6. **For tests, continue DUnitX conventions** in `Tests/` and register fixtures properly.
7. **Respect libclang boundary assumptions** (API signatures/runtime DLL availability); do not casually alter Clang interop definitions.

## HOW TO WORK IN THIS CODEBASE
- Start from `Chet.Project` to understand/extend settings.
- For translation behavior changes, inspect `Chet.HeaderTranslator` first.
- For generated formatting/layout changes, use `Chet.SourceWriter` and/or `Chet.CommentWriter`.
- For output rewrite behavior, adjust postprocessing path (`Chet.Postprocessor`) and only touch `ScriptStringList` if explicitly required.
- For UI changes, keep `Form.Main` as orchestrator and avoid embedding parser logic there.

### Testing guidance
- Existing test project: `Tests/ChetTests.dproj`.
- Framework: DUnitX (with TestInsight integration).
- Current coverage appears minimal in `Tests/TestChetMain.pas` (mostly scaffold).
- For new features/fixes, add focused DUnitX fixtures in `Tests/` that mirror affected `Chet.*` units.

## UNCERTAINTIES
- Tooling returned inconsistent content for some `.dpr/.dproj` reads during discovery, so some project-entry detail is inferred from partial confirmation plus other files.
- Test coverage depth is currently unclear; test project wiring exists, but fixture implementation appears sparse.
- `ScriptStringList` seems bundled external code; ownership (pure vendored vs locally maintained fork) is not fully documented in-repo.
