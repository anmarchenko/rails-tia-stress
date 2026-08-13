# frozen_string_literal: true

module WorkloadPaths
  class Path1904
    INDEX = 1904
    MODEL_OFFSETS = [103, 31, 139, 100, 79, 154, 123, 9, 7, 163, 133, 4].freeze
    SALT = 61033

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
