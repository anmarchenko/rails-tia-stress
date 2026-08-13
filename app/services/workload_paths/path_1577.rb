# frozen_string_literal: true

module WorkloadPaths
  class Path1577
    INDEX = 1577
    MODEL_OFFSETS = [113, 123, 79, 82, 176, 188, 21, 179, 4, 37].freeze
    SALT = 97118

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
