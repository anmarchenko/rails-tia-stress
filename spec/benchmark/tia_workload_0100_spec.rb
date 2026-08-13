# frozen_string_literal: true

require "rails_helper"

RSpec.describe "High-cardinality TIA workload suite 0100", type: :model do
  it "executes high-cardinality TIA workload 991", workload_seed: 991 do
    summary = Workload::Runner.call(seed: 991)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 992", workload_seed: 992 do
    summary = Workload::Runner.call(seed: 992)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 993", workload_seed: 993 do
    summary = Workload::Runner.call(seed: 993)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 994", workload_seed: 994 do
    summary = Workload::Runner.call(seed: 994)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 995", workload_seed: 995 do
    summary = Workload::Runner.call(seed: 995)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 996", workload_seed: 996 do
    summary = Workload::Runner.call(seed: 996)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 997", workload_seed: 997 do
    summary = Workload::Runner.call(seed: 997)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 998", workload_seed: 998 do
    summary = Workload::Runner.call(seed: 998)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 999", workload_seed: 999 do
    summary = Workload::Runner.call(seed: 999)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 1000", workload_seed: 1000 do
    summary = Workload::Runner.call(seed: 1000)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end
end
