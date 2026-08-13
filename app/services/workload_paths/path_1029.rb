# frozen_string_literal: true

module WorkloadPaths
  class Path1029
    INDEX = 1029
    MODEL_OFFSETS = [23, 131, 56, 28].freeze
    SALT = 53397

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
