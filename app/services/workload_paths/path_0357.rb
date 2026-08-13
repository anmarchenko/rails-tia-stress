# frozen_string_literal: true

module WorkloadPaths
  class Path0357
    INDEX = 357
    MODEL_OFFSETS = [126, 72, 156, 144, 120, 179, 54, 28].freeze
    SALT = 17229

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
