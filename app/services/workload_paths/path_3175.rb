# frozen_string_literal: true

module WorkloadPaths
  class Path3175
    INDEX = 3175
    MODEL_OFFSETS = [74, 89, 158, 147, 98, 190, 86, 12, 174, 46, 124, 10].freeze
    SALT = 92547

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
