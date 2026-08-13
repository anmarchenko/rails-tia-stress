# frozen_string_literal: true

module WorkloadPaths
  class Path2110
    INDEX = 2110
    MODEL_OFFSETS = [136, 176, 28, 161, 198, 56, 53, 167, 109, 152].freeze
    SALT = 86064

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
