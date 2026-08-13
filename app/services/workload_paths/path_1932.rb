# frozen_string_literal: true

module WorkloadPaths
  class Path1932
    INDEX = 1932
    MODEL_OFFSETS = [190, 150, 23, 131, 81, 103, 110, 75, 139, 176].freeze
    SALT = 79885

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
