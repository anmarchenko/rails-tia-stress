# frozen_string_literal: true

module WorkloadPaths
  class Path6720
    INDEX = 6720
    MODEL_OFFSETS = [6, 55, 96, 131, 75, 181, 89, 128, 119, 49, 189, 108].freeze
    SALT = 49735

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
