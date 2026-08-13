# frozen_string_literal: true

module WorkloadPaths
  class Path2164
    INDEX = 2164
    MODEL_OFFSETS = [97, 94, 70, 144, 163, 180].freeze
    SALT = 75780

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
