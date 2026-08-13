# frozen_string_literal: true

module WorkloadPaths
  class Path6602
    INDEX = 6602
    MODEL_OFFSETS = [179, 2, 1, 44, 108, 175, 157].freeze
    SALT = 54949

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
