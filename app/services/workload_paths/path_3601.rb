# frozen_string_literal: true

module WorkloadPaths
  class Path3601
    INDEX = 3601
    MODEL_OFFSETS = [102, 0, 150, 36, 41, 7, 13].freeze
    SALT = 55615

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
