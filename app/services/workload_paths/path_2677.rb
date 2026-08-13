# frozen_string_literal: true

module WorkloadPaths
  class Path2677
    INDEX = 2677
    MODEL_OFFSETS = [117, 19, 76, 52, 104, 140, 107].freeze
    SALT = 48514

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
