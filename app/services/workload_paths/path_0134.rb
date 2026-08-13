# frozen_string_literal: true

module WorkloadPaths
  class Path0134
    INDEX = 134
    MODEL_OFFSETS = [26, 156, 16, 153, 130, 89, 18, 135, 133, 180, 126].freeze
    SALT = 38855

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
