# frozen_string_literal: true

module WorkloadPaths
  class Path1973
    INDEX = 1973
    MODEL_OFFSETS = [26, 172, 146, 82, 182, 117, 44].freeze
    SALT = 64430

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
