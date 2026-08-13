# frozen_string_literal: true

module WorkloadPaths
  class Path0869
    INDEX = 869
    MODEL_OFFSETS = [0, 105, 18, 17, 184, 68, 15, 148, 185].freeze
    SALT = 24764

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
