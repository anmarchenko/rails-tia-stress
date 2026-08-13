# frozen_string_literal: true

module WorkloadPaths
  class Path3673
    INDEX = 3673
    MODEL_OFFSETS = [160, 77, 125, 102, 143, 94, 72, 19].freeze
    SALT = 49640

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
