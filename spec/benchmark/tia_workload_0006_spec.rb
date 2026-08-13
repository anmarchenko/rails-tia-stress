# frozen_string_literal: true

require "rails_helper"

RSpec.describe "High-cardinality TIA workload suite 0006", type: :model do
  it "executes high-cardinality TIA workload 51", workload_seed: 51 do
    summary = Workload::Runner.call(seed: 51)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 52", workload_seed: 52 do
    summary = Workload::Runner.call(seed: 52)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 53", workload_seed: 53 do
    summary = Workload::Runner.call(seed: 53)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 54", workload_seed: 54 do
    summary = Workload::Runner.call(seed: 54)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 55", workload_seed: 55 do
    summary = Workload::Runner.call(seed: 55)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 56", workload_seed: 56 do
    summary = Workload::Runner.call(seed: 56)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 57", workload_seed: 57 do
    summary = Workload::Runner.call(seed: 57)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 58", workload_seed: 58 do
    summary = Workload::Runner.call(seed: 58)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 59", workload_seed: 59 do
    summary = Workload::Runner.call(seed: 59)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 60", workload_seed: 60 do
    summary = Workload::Runner.call(seed: 60)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end
end
