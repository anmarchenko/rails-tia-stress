# frozen_string_literal: true

module WorkloadPaths
  class Path4757
    INDEX = 4757
    MODEL_OFFSETS = [135, 194, 185, 179, 47, 98, 27, 81, 6, 111, 156, 167].freeze
    SALT = 72368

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
