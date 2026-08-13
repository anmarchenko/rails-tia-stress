# frozen_string_literal: true

module WorkloadPaths
  class Path4493
    INDEX = 4493
    MODEL_OFFSETS = [24, 76, 187, 92, 154, 87, 136].freeze
    SALT = 96434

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
