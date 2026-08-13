# frozen_string_literal: true

module WorkloadPaths
  class Path3170
    INDEX = 3170
    MODEL_OFFSETS = [50, 85, 0, 32, 61, 111, 129, 9, 64, 169, 84].freeze
    SALT = 59328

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
