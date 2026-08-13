# frozen_string_literal: true

module WorkloadPaths
  class Path2776
    INDEX = 2776
    MODEL_OFFSETS = [175, 107, 185, 154, 88, 39, 77].freeze
    SALT = 76278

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
