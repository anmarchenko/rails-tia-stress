# frozen_string_literal: true

module WorkloadPaths
  class Path2309
    INDEX = 2309
    MODEL_OFFSETS = [2, 98, 173, 108, 28, 187, 48, 10, 100, 13].freeze
    SALT = 57914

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
