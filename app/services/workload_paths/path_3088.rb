# frozen_string_literal: true

module WorkloadPaths
  class Path3088
    INDEX = 3088
    MODEL_OFFSETS = [72, 153, 138, 151, 87, 133, 42].freeze
    SALT = 92334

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
