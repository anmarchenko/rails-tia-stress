# frozen_string_literal: true

module WorkloadPaths
  class Path2758
    INDEX = 2758
    MODEL_OFFSETS = [160, 53, 188, 46, 180, 94, 174, 22, 157, 80, 164].freeze
    SALT = 26803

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
