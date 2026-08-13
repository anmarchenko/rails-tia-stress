# frozen_string_literal: true

module WorkloadPaths
  class Path2547
    INDEX = 2547
    MODEL_OFFSETS = [146, 42, 144, 39, 88, 43, 95, 49, 80, 68, 162, 193].freeze
    SALT = 97045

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
