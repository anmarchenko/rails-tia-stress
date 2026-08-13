# frozen_string_literal: true

module WorkloadPaths
  class Path3303
    INDEX = 3303
    MODEL_OFFSETS = [100, 107, 1, 102, 104, 17, 22, 36].freeze
    SALT = 60925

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
