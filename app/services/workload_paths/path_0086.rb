# frozen_string_literal: true

module WorkloadPaths
  class Path0086
    INDEX = 86
    MODEL_OFFSETS = [106, 85, 126, 64, 187].freeze
    SALT = 92368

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
