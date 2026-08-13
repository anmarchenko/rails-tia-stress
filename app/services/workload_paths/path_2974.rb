# frozen_string_literal: true

module WorkloadPaths
  class Path2974
    INDEX = 2974
    MODEL_OFFSETS = [88, 67, 76, 42, 72, 10, 124, 6, 114, 132, 173].freeze
    SALT = 36798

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
