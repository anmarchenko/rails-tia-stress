# frozen_string_literal: true

module WorkloadPaths
  class Path2461
    INDEX = 2461
    MODEL_OFFSETS = [70, 78, 22, 183, 65, 60, 44, 160, 18, 196, 170, 173].freeze
    SALT = 24401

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
