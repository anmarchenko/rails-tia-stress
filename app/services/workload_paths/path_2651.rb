# frozen_string_literal: true

module WorkloadPaths
  class Path2651
    INDEX = 2651
    MODEL_OFFSETS = [62, 26, 148, 12, 21, 163, 50, 35, 121, 155, 30, 189].freeze
    SALT = 55178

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
