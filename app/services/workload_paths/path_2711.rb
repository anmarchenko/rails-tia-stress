# frozen_string_literal: true

module WorkloadPaths
  class Path2711
    INDEX = 2711
    MODEL_OFFSETS = [110, 15, 36, 115, 0].freeze
    SALT = 99804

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
