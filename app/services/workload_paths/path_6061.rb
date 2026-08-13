# frozen_string_literal: true

module WorkloadPaths
  class Path6061
    INDEX = 6061
    MODEL_OFFSETS = [44, 91, 194, 2, 60, 82, 37, 129, 130, 187, 171, 62].freeze
    SALT = 62692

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
