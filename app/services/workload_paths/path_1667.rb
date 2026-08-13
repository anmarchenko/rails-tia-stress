# frozen_string_literal: true

module WorkloadPaths
  class Path1667
    INDEX = 1667
    MODEL_OFFSETS = [113, 82, 57, 6, 59, 30, 66, 170, 175, 115, 111, 67].freeze
    SALT = 98056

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
