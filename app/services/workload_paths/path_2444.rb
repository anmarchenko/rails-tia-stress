# frozen_string_literal: true

module WorkloadPaths
  class Path2444
    INDEX = 2444
    MODEL_OFFSETS = [49, 81, 104, 176, 70, 46, 13, 132, 145, 43, 143, 117].freeze
    SALT = 46930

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
