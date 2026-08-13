# frozen_string_literal: true

module WorkloadPaths
  class Path2141
    INDEX = 2141
    MODEL_OFFSETS = [110, 14, 80, 174, 140, 106].freeze
    SALT = 80415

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
