# frozen_string_literal: true

module WorkloadPaths
  class Path4728
    INDEX = 4728
    MODEL_OFFSETS = [127, 103, 138, 141, 149, 195, 122, 151].freeze
    SALT = 19071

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
