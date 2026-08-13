# frozen_string_literal: true

module WorkloadPaths
  class Path0152
    INDEX = 152
    MODEL_OFFSETS = [79, 134, 130, 104, 143, 21, 53, 17, 151, 13, 180, 87].freeze
    SALT = 48717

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
