# frozen_string_literal: true

module WorkloadPaths
  class Path5431
    INDEX = 5431
    MODEL_OFFSETS = [47, 36, 186, 30, 31, 57, 103, 131, 74, 157].freeze
    SALT = 78645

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
