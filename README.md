# Cangjie JIT tests

An OCaml differential runner for `cangjie-jit-standalone`. Each `.cj` file is a standalone program. The runner compiles and runs it with `cjc -O0` and `cjc -O2`, runs it with `cangjie-jit`, and requires all three runs to succeed and produce byte-identical stdout.

Requires OCaml 4.14+, Dune 3+, a Cangjie SDK environment with `cjc` on `PATH`, and the standalone JIT's build dependencies (Python 3, CMake, Clang, and the matching SDK libraries and headers).

```sh
./run-tests
```

By default, the runner discovers `.cj` files recursively under `tests/`, then runs `python3 build.py` once in `../cangjie-jit-standalone` to configure and build **Release** before executing any runnable case. A failed build aborts the run. `--skip-build` uses the existing `build-clang/cangjie-jit` without checking its build type. If every case is skipped, no build is needed.

```sh
./run-tests --input-dir /path/to/cases --jit-dir /path/to/checkout --cjc-path /sdk/bin/cjc --runs 3
```

Tests run up to four cases concurrently by default. Use `--jobs N` to change the limit or `--jobs 1` for serial execution. Results are reported in discovery order.

To skip a case, put `// SKIP: <reason>` on the first line of its `.cj` file. The runner reports the reason without compiling or executing that case. Skips are counted separately and do not fail the run.

Test artifacts stay in temporary working directories and are removed after each run. Exit codes: `0` no test failures, `1` test failures, `2` setup or usage errors.

## Benchmarks

```sh
./run-benchmarks --input-dir /path/to/benchmarks --runs 3
```

`run-benchmarks` defaults to five runs per case and rebuilds the JIT in Release unless `--skip-build` is passed. It reports mean subprocess wall times: separate compile and run times for each `cjc` optimization level, and combined compile-and-run time for the standalone JIT. These measurements include process startup but exclude the pre-test rebuild. Only passing cases report timings.

Timing runs default to one job to avoid contention between cases. Explicit `--jobs N` overrides that default, but concurrent cases can affect measured wall times.

## JSON output

```sh
./run-tests --json > report.jsonl
./run-benchmarks --json --stats-json timings.json --runs 3 > report.jsonl
```

`--json` replaces terminal output with one JSON object per line: `progress` and `result` for each runnable case, a `result` with `status: "skipped"` and `reason` for each skipped case, then `summary`. Setup errors emit an `error` event; Release build logs go to stderr. Case indices and failed run numbers start at 1.

`--stats-json FILE` enables timing and writes a separate JSON document with a `tests` array of passing cases, run counts, and mean wall times in milliseconds. Failed and skipped cases are reported in the run output but omitted from that file.
