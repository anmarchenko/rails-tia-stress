# frozen_string_literal: true

module WorkloadPaths
  class Path2028
    INDEX = 2028
    MODEL_OFFSETS = [104, 173, 31, 42, 167, 113, 193, 183, 27, 4, 199].freeze
    SALT = 19703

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
