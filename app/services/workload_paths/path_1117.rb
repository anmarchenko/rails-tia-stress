# frozen_string_literal: true

module WorkloadPaths
  class Path1117
    INDEX = 1117
    MODEL_OFFSETS = [116, 80, 96].freeze
    SALT = 62424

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
