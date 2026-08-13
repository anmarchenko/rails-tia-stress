# frozen_string_literal: true

module WorkloadPaths
  class Path1188
    INDEX = 1188
    MODEL_OFFSETS = [161, 185, 187, 178, 2, 14, 3, 129, 136].freeze
    SALT = 26286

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
