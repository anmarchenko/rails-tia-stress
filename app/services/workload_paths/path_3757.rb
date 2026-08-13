# frozen_string_literal: true

module WorkloadPaths
  class Path3757
    INDEX = 3757
    MODEL_OFFSETS = [32, 68, 156, 139, 158, 31, 120, 2, 136].freeze
    SALT = 62274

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
