# frozen_string_literal: true

module WorkloadPaths
  class Path0473
    INDEX = 473
    MODEL_OFFSETS = [166, 87, 72, 144, 47, 142, 186, 88, 172, 63].freeze
    SALT = 10569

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
