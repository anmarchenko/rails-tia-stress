# frozen_string_literal: true

module WorkloadPaths
  class Path5095
    INDEX = 5095
    MODEL_OFFSETS = [148, 96, 193, 69, 64, 17, 94, 122, 84, 162, 72, 42].freeze
    SALT = 79510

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
