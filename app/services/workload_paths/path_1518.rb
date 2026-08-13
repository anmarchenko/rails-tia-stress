# frozen_string_literal: true

module WorkloadPaths
  class Path1518
    INDEX = 1518
    MODEL_OFFSETS = [117, 68, 17, 55, 72, 152, 116, 104, 44].freeze
    SALT = 32725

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
