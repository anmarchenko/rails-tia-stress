# frozen_string_literal: true

module WorkloadPaths
  class Path3090
    INDEX = 3090
    MODEL_OFFSETS = [25, 33, 102, 89, 1, 153, 9, 127, 83].freeze
    SALT = 57865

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
