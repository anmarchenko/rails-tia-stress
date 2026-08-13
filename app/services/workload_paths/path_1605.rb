# frozen_string_literal: true

module WorkloadPaths
  class Path1605
    INDEX = 1605
    MODEL_OFFSETS = [20, 18, 29, 4, 6, 159, 160, 152, 17, 163].freeze
    SALT = 17178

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
