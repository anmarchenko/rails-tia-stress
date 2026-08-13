# frozen_string_literal: true

module WorkloadPaths
  class Path6505
    INDEX = 6505
    MODEL_OFFSETS = [41, 162, 71, 29, 104, 142, 13, 5, 54, 92].freeze
    SALT = 75915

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
