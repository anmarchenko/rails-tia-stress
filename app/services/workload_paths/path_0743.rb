# frozen_string_literal: true

module WorkloadPaths
  class Path0743
    INDEX = 743
    MODEL_OFFSETS = [197, 142, 40].freeze
    SALT = 71345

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
