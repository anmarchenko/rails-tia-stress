# frozen_string_literal: true

module WorkloadPaths
  class Path2374
    INDEX = 2374
    MODEL_OFFSETS = [144, 119, 124, 120, 105, 110, 4, 65, 91, 17, 173, 111].freeze
    SALT = 42596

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
