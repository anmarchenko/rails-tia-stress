# frozen_string_literal: true

module WorkloadPaths
  class Path0567
    INDEX = 567
    MODEL_OFFSETS = [10, 5, 71, 166, 31, 17, 156, 143].freeze
    SALT = 10147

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
