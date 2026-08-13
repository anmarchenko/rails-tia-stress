# frozen_string_literal: true

module WorkloadPaths
  class Path6638
    INDEX = 6638
    MODEL_OFFSETS = [140, 150, 142, 37, 160, 76, 113, 187, 88, 11, 107, 147].freeze
    SALT = 35707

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
