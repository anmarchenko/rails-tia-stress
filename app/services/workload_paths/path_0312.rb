# frozen_string_literal: true

module WorkloadPaths
  class Path0312
    INDEX = 312
    MODEL_OFFSETS = [138, 84, 52, 63, 112, 67, 142, 111, 36].freeze
    SALT = 76697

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
