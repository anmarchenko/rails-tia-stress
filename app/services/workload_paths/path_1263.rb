# frozen_string_literal: true

module WorkloadPaths
  class Path1263
    INDEX = 1263
    MODEL_OFFSETS = [48, 28, 146, 62, 111, 27, 10, 102, 70, 124].freeze
    SALT = 46066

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
