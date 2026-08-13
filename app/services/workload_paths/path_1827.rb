# frozen_string_literal: true

module WorkloadPaths
  class Path1827
    INDEX = 1827
    MODEL_OFFSETS = [41, 59, 112, 24, 140, 26, 163, 177, 44].freeze
    SALT = 15716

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
