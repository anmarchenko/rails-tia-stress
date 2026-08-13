# frozen_string_literal: true

module WorkloadPaths
  class Path3502
    INDEX = 3502
    MODEL_OFFSETS = [168, 101, 72, 40].freeze
    SALT = 16197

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
