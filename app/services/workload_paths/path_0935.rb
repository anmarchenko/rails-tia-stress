# frozen_string_literal: true

module WorkloadPaths
  class Path0935
    INDEX = 935
    MODEL_OFFSETS = [63, 134, 192, 94, 139, 1, 113, 46, 84, 156, 175].freeze
    SALT = 12709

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
