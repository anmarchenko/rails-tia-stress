# frozen_string_literal: true

module WorkloadPaths
  class Path3580
    INDEX = 3580
    MODEL_OFFSETS = [179, 111, 182, 10, 64, 151, 14, 144].freeze
    SALT = 36244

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
