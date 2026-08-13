# frozen_string_literal: true

module WorkloadPaths
  class Path3046
    INDEX = 3046
    MODEL_OFFSETS = [67, 108, 25, 193, 179, 2, 45, 26].freeze
    SALT = 18941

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
