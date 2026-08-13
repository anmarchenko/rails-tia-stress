# frozen_string_literal: true

module WorkloadPaths
  class Path0242
    INDEX = 242
    MODEL_OFFSETS = [25, 71, 133, 41, 92, 173, 131].freeze
    SALT = 19212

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
