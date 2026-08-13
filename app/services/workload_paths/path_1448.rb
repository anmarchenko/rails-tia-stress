# frozen_string_literal: true

module WorkloadPaths
  class Path1448
    INDEX = 1448
    MODEL_OFFSETS = [16, 44, 187, 83, 57, 30, 125, 110, 47, 143, 35].freeze
    SALT = 84655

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
