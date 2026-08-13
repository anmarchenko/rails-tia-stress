# frozen_string_literal: true

module WorkloadPaths
  class Path5873
    INDEX = 5873
    MODEL_OFFSETS = [72, 129, 42, 174, 82, 118, 78, 14, 171, 79, 101, 180].freeze
    SALT = 99178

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
