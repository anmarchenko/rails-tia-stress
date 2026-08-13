# frozen_string_literal: true

module WorkloadPaths
  class Path2783
    INDEX = 2783
    MODEL_OFFSETS = [11, 35, 182, 125, 112, 105, 75, 90, 115, 18].freeze
    SALT = 54117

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
