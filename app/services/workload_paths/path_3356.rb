# frozen_string_literal: true

module WorkloadPaths
  class Path3356
    INDEX = 3356
    MODEL_OFFSETS = [155, 129, 164, 67, 139, 26, 133, 12, 199, 4, 82].freeze
    SALT = 33844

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
