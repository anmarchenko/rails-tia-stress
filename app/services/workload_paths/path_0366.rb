# frozen_string_literal: true

module WorkloadPaths
  class Path0366
    INDEX = 366
    MODEL_OFFSETS = [108, 165, 58, 188, 110, 140].freeze
    SALT = 80323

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
