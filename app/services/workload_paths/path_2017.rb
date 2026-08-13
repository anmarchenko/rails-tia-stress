# frozen_string_literal: true

module WorkloadPaths
  class Path2017
    INDEX = 2017
    MODEL_OFFSETS = [149, 72, 152, 45, 7, 133, 84, 16, 92, 157, 79].freeze
    SALT = 88345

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
