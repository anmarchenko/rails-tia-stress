# frozen_string_literal: true

module WorkloadPaths
  class Path5381
    INDEX = 5381
    MODEL_OFFSETS = [18, 150, 15, 191, 71, 35, 180, 30, 124, 87, 48, 101].freeze
    SALT = 25685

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
