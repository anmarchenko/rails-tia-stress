# frozen_string_literal: true

module WorkloadPaths
  class Path1768
    INDEX = 1768
    MODEL_OFFSETS = [130, 167, 5, 131, 182, 185, 77].freeze
    SALT = 85877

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
