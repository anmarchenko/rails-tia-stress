# Rails TIA Stress

Rails TIA Stress is a synthetic Rails/RSpec workload for measuring Datadog Test
Impact Analysis overhead in a shape inspired by a large Rails CI application.
It intentionally favors repeatability over business realism.

Every example:

- selects 200 of 3,000 Active Record model classes and builds them through
  FactoryBot, including a nested persisted account/project graph;
- optionally allocates instances of 20 distinct named value-object classes
  defined beside every selected model, approximating allocation-heavy factory
  graphs while directly exercising TIA's class and ancestor tracking;
- persists a configurable subset of those records to SQLite;
- selects 800 of 7,000 heterogeneous service paths; every path touches its own
  deterministic-random 3–12-model subset and returns a small aggregate. The
  path work is intentionally minimal so the benchmark isolates TIA's per-file
  tracking cost instead of measuring application string processing;
- runs half of the service paths in a second thread, approximating Ruby work
  performed by an in-process Puma request thread; and
- when TIA is enabled, selects 1,000 of 10,000 tracked JavaScript paths and adds them to the active
  Datadog test through `Datadog::CI.active_test.add_impacted_files`.

Together, the selected model and service files provide about 1,000 distinct
Ruby workload files per example from a 10,000-file Ruby pool. The generated
JavaScript tree provides another 1,000 custom impacted files per example from a
10,000-file frontend pool.

## Setup

```sh
bundle install
RAILS_ENV=test bundle exec rails db:prepare
bundle exec rake workload:generate
bundle exec rspec spec/generated
```

The default generated suite is the full-scale profile: exactly 8,000
spec files and 75,000 examples. Workload dimensions can also be changed
independently:

```sh
WORKLOAD_SUITES=100 WORKLOAD_EXAMPLES=1000 bundle exec rake workload:generate
WORKLOAD_MODEL_ALLOCATIONS=5 WORKLOAD_PERSISTED_RECORDS=20 bundle exec rspec spec/generated
```

The repository also contains a committed, repeatable 100-suite/1,000-example
profile under `spec/benchmark` for local paired benchmarks and CI. This retains
the expensive per-example behavior while keeping repeated measurements
practical. The committed 4-suite/16-example profile under `spec/smoke` exists
only as an explicitly named smoke check for setup debugging.

To restore the full-scale profile after running a smaller one:

```sh
WORKLOAD_SUITES=8000 WORKLOAD_EXAMPLES=75000 bundle exec rake workload:generate
bundle exec rspec spec/generated
```

`WORKLOAD_THREADED=false` keeps all service execution on the RSpec example
thread. This is useful as a diagnostic comparison, not as the representative
default. Set `WORKLOAD_CUSTOM_IMPACTED_FILES=false` to isolate native Ruby
coverage from custom frontend path processing.

`WORKLOAD_CUSTOM_IMPACTED_FILES_BATCH_SIZE=1` registers custom paths as they
are observed rather than as one preassembled list.
`WORKLOAD_ABSOLUTE_CUSTOM_IMPACTED_FILES=true` supplies the absolute paths
shown in the public API example; serialized coverage remains repository-relative.

`WORKLOAD_MODEL_VARIANTS=20` adds 4,000 short-lived value objects per example
across 4,000 distinct classes defined in the same 200 selected model files.
The test-level TIA benchmark uses this allocation-heavy setting while retaining
600 fully initialized FactoryBot records per example.

## Regenerating source fixtures

The 20,000 tracked workload fixtures and the benchmark/smoke spec profiles are
deterministic. Regenerate them after changing their dimensions or templates
with:

```sh
bundle exec ruby script/generate_workload_sources
WORKLOAD_OUTPUT=spec/benchmark WORKLOAD_SUITES=100 WORKLOAD_EXAMPLES=1000 bundle exec ruby script/generate_specs
WORKLOAD_OUTPUT=spec/smoke WORKLOAD_SUITES=4 WORKLOAD_EXAMPLES=16 bundle exec ruby script/generate_specs
```

Commit all resulting changes except `spec/generated`, which is intentionally
ignored because it holds the selectable full-suite runtime profile.
