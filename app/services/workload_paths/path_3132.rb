# frozen_string_literal: true

module WorkloadPaths
  class Path3132
    INDEX = 3132
    MODEL_OFFSETS = [41, 134, 31, 105, 27, 131, 3, 8, 159, 35].freeze
    SALT = 52268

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
