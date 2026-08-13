# frozen_string_literal: true

module WorkloadPaths
  class Path5366
    INDEX = 5366
    MODEL_OFFSETS = [171, 55, 132, 165, 104, 118].freeze
    SALT = 82468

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
