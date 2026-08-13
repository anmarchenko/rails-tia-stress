# frozen_string_literal: true

module WorkloadPaths
  class Path3521
    INDEX = 3521
    MODEL_OFFSETS = [145, 31, 16, 155, 156, 46, 196, 102, 120, 179, 79].freeze
    SALT = 77173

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
