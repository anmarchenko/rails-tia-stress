# frozen_string_literal: true

module WorkloadPaths
  class Path1202
    INDEX = 1202
    MODEL_OFFSETS = [65, 21, 181, 92, 80, 1, 94, 178, 155, 62].freeze
    SALT = 53614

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
