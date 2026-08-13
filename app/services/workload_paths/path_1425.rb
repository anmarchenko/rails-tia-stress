# frozen_string_literal: true

module WorkloadPaths
  class Path1425
    INDEX = 1425
    MODEL_OFFSETS = [102, 24, 74, 8, 122].freeze
    SALT = 65032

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
