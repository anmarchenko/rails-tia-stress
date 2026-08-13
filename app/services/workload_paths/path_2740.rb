# frozen_string_literal: true

module WorkloadPaths
  class Path2740
    INDEX = 2740
    MODEL_OFFSETS = [147, 160, 64, 54, 193, 166, 145, 151, 134, 44, 139].freeze
    SALT = 22383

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
