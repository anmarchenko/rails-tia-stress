# frozen_string_literal: true

module WorkloadPaths
  class Path1580
    INDEX = 1580
    MODEL_OFFSETS = [133, 51, 120, 82, 60, 179, 46, 44].freeze
    SALT = 28096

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
