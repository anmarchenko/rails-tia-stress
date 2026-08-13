# frozen_string_literal: true

module WorkloadPaths
  class Path1295
    INDEX = 1295
    MODEL_OFFSETS = [24, 68, 140, 108, 99, 84, 94, 62, 159, 166, 125].freeze
    SALT = 26916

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
