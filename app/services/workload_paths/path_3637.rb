# frozen_string_literal: true

module WorkloadPaths
  class Path3637
    INDEX = 3637
    MODEL_OFFSETS = [163, 111, 12, 1, 65, 46, 14, 36, 193].freeze
    SALT = 25913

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
