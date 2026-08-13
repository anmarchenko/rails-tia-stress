# frozen_string_literal: true

module WorkloadPaths
  class Path3230
    INDEX = 3230
    MODEL_OFFSETS = [114, 29, 159, 44, 115, 47, 77, 45, 132].freeze
    SALT = 28663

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
