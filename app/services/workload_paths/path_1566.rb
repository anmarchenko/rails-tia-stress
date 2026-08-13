# frozen_string_literal: true

module WorkloadPaths
  class Path1566
    INDEX = 1566
    MODEL_OFFSETS = [66, 82, 163, 103, 128, 0, 165, 15].freeze
    SALT = 60028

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
