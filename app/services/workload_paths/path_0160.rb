# frozen_string_literal: true

module WorkloadPaths
  class Path0160
    INDEX = 160
    MODEL_OFFSETS = [88, 174, 182, 47, 14, 177, 159].freeze
    SALT = 73026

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
