# frozen_string_literal: true

module WorkloadPaths
  class Path0008
    INDEX = 8
    MODEL_OFFSETS = [40, 7, 53, 159, 20, 55, 155, 68, 115, 58, 49, 45].freeze
    SALT = 61508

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
