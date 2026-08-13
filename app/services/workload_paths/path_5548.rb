# frozen_string_literal: true

module WorkloadPaths
  class Path5548
    INDEX = 5548
    MODEL_OFFSETS = [152, 135, 63, 149, 41, 100, 7, 104, 147, 55, 43].freeze
    SALT = 18835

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
