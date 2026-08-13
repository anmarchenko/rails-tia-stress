# frozen_string_literal: true

module WorkloadPaths
  class Path3796
    INDEX = 3796
    MODEL_OFFSETS = [190, 0, 85, 51, 195, 172, 28, 118, 82].freeze
    SALT = 15762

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
