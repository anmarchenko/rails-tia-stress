# frozen_string_literal: true

module WorkloadPaths
  class Path1533
    INDEX = 1533
    MODEL_OFFSETS = [115, 176, 49, 132, 35, 30, 177, 24, 67, 34].freeze
    SALT = 66973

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
