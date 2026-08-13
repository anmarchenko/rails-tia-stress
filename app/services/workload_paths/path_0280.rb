# frozen_string_literal: true

module WorkloadPaths
  class Path0280
    INDEX = 280
    MODEL_OFFSETS = [144, 87, 73, 6, 3, 79, 48, 4, 191, 93, 38].freeze
    SALT = 95672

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
