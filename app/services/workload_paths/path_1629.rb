# frozen_string_literal: true

module WorkloadPaths
  class Path1629
    INDEX = 1629
    MODEL_OFFSETS = [65, 28, 199, 190, 30, 116, 9, 56].freeze
    SALT = 96265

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
