# frozen_string_literal: true

FactoryBot.define do
  Workload::Catalog::MODEL_CLASS_NAMES.each_with_index do |class_name, offset|
    factory format("workload_model_%04d", offset + 1).to_sym, class: class_name
  end
end
