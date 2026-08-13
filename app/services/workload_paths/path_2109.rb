# frozen_string_literal: true

module WorkloadPaths
  class Path2109
    INDEX = 2109
    MODEL_OFFSETS = [2, 145, 85, 108, 199, 154, 142, 119, 195, 34].freeze
    SALT = 88396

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
