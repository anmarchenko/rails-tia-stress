# frozen_string_literal: true

module WorkloadPaths
  class Path2130
    INDEX = 2130
    MODEL_OFFSETS = [123, 55, 129, 195, 87, 13, 38, 29].freeze
    SALT = 21376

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
