# frozen_string_literal: true

module WorkloadPaths
  class Path3212
    INDEX = 3212
    MODEL_OFFSETS = [11, 109, 5, 68, 130, 153, 183, 88, 92].freeze
    SALT = 90576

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
