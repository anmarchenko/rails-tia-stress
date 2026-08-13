# frozen_string_literal: true

module WorkloadPaths
  class Path6624
    INDEX = 6624
    MODEL_OFFSETS = [151, 55, 42, 14, 159, 1, 13, 74, 23, 99, 18, 5].freeze
    SALT = 89530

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
