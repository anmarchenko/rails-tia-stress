# frozen_string_literal: true

module WorkloadPaths
  class Path1172
    INDEX = 1172
    MODEL_OFFSETS = [171, 184, 57, 33, 111, 1].freeze
    SALT = 36014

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
