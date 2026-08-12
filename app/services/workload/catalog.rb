# frozen_string_literal: true

module Workload
  module Catalog
    MODEL_CLASS_NAMES = Array.new(MODEL_COUNT) do |offset|
      format("WorkloadModels::Model%04d", offset + 1)
    end.freeze

    MODEL_FACTORY_NAMES = Array.new(MODEL_COUNT) do |offset|
      format("workload_model_%04d", offset + 1).to_sym
    end.freeze

    PATH_CLASS_NAMES = Array.new(PATH_COUNT) do |offset|
      format("WorkloadPaths::Path%04d", offset + 1)
    end.freeze

    MODEL_INDEXES = (0...MODEL_COUNT).to_a.freeze
    PATH_INDEXES = (0...PATH_COUNT).to_a.freeze
  end
end
