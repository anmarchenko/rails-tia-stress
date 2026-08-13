# frozen_string_literal: true

module WorkloadPaths
  class Path3388
    INDEX = 3388
    MODEL_OFFSETS = [48, 17, 38, 187, 3, 74].freeze
    SALT = 22226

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
