# frozen_string_literal: true

module WorkloadPaths
  class Path2483
    INDEX = 2483
    MODEL_OFFSETS = [116, 107, 46, 169, 135, 128, 6, 192, 111, 14, 97, 82].freeze
    SALT = 74476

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
