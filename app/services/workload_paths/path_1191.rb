# frozen_string_literal: true

module WorkloadPaths
  class Path1191
    INDEX = 1191
    MODEL_OFFSETS = [78, 88, 171, 190, 105, 179, 68, 71, 1].freeze
    SALT = 62848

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
