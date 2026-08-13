# frozen_string_literal: true

module WorkloadPaths
  class Path4340
    INDEX = 4340
    MODEL_OFFSETS = [199, 139, 114, 94, 182, 27].freeze
    SALT = 22964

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
