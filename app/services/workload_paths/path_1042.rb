# frozen_string_literal: true

module WorkloadPaths
  class Path1042
    INDEX = 1042
    MODEL_OFFSETS = [115, 127, 116, 91, 134, 83, 170, 63, 41, 180].freeze
    SALT = 54897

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
