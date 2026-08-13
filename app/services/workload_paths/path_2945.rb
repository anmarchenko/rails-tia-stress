# frozen_string_literal: true

module WorkloadPaths
  class Path2945
    INDEX = 2945
    MODEL_OFFSETS = [33, 151, 139, 3, 68, 89, 103, 80, 101, 144, 192, 126].freeze
    SALT = 42648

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
