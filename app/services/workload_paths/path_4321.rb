# frozen_string_literal: true

module WorkloadPaths
  class Path4321
    INDEX = 4321
    MODEL_OFFSETS = [185, 124, 62, 105, 120, 194].freeze
    SALT = 79490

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
