# frozen_string_literal: true

module WorkloadPaths
  class Path6281
    INDEX = 6281
    MODEL_OFFSETS = [99, 2, 109, 80, 85, 147, 154, 182, 1].freeze
    SALT = 27891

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
