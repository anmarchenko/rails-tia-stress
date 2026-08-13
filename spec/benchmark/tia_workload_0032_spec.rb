# frozen_string_literal: true

require "rails_helper"

RSpec.describe "High-cardinality TIA workload suite 0032", type: :model do
  it "executes high-cardinality TIA workload 311", workload_seed: 311 do
    summary = Workload::Runner.call(seed: 311)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 312", workload_seed: 312 do
    summary = Workload::Runner.call(seed: 312)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 313", workload_seed: 313 do
    summary = Workload::Runner.call(seed: 313)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 314", workload_seed: 314 do
    summary = Workload::Runner.call(seed: 314)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 315", workload_seed: 315 do
    summary = Workload::Runner.call(seed: 315)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 316", workload_seed: 316 do
    summary = Workload::Runner.call(seed: 316)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 317", workload_seed: 317 do
    summary = Workload::Runner.call(seed: 317)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 318", workload_seed: 318 do
    summary = Workload::Runner.call(seed: 318)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 319", workload_seed: 319 do
    summary = Workload::Runner.call(seed: 319)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 320", workload_seed: 320 do
    summary = Workload::Runner.call(seed: 320)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end
end
