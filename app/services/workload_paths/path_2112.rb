# frozen_string_literal: true

module WorkloadPaths
  class Path2112
    INDEX = 2112
    MODEL_OFFSETS = [19, 73, 78, 120, 170, 0, 111, 164, 68].freeze
    SALT = 95616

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
