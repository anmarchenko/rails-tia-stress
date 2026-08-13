# frozen_string_literal: true

require "rails_helper"

RSpec.describe "High-cardinality TIA workload suite 0064", type: :model do
  it "executes high-cardinality TIA workload 631", workload_seed: 631 do
    summary = Workload::Runner.call(seed: 631)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 632", workload_seed: 632 do
    summary = Workload::Runner.call(seed: 632)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 633", workload_seed: 633 do
    summary = Workload::Runner.call(seed: 633)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 634", workload_seed: 634 do
    summary = Workload::Runner.call(seed: 634)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 635", workload_seed: 635 do
    summary = Workload::Runner.call(seed: 635)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 636", workload_seed: 636 do
    summary = Workload::Runner.call(seed: 636)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 637", workload_seed: 637 do
    summary = Workload::Runner.call(seed: 637)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 638", workload_seed: 638 do
    summary = Workload::Runner.call(seed: 638)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 639", workload_seed: 639 do
    summary = Workload::Runner.call(seed: 639)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end

  it "executes high-cardinality TIA workload 640", workload_seed: 640 do
    summary = Workload::Runner.call(seed: 640)

    expect(summary.checksum).to be_positive
    expect(summary.model_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_ALLOCATIONS", "3"), 10))
    expect(summary.model_variant_instances).to eq(Workload::MODELS_PER_TEST * Integer(ENV.fetch("WORKLOAD_MODEL_VARIANTS", "0"), 10))
    expect(summary.path_results).to eq(Workload::PATHS_PER_TEST)
  end
end
