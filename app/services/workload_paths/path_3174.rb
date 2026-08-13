# frozen_string_literal: true

module WorkloadPaths
  class Path3174
    INDEX = 3174
    MODEL_OFFSETS = [34, 150, 31, 52, 32, 173, 58].freeze
    SALT = 33054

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
