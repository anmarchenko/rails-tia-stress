# frozen_string_literal: true

module WorkloadPaths
  class Path4798
    INDEX = 4798
    MODEL_OFFSETS = [7, 163, 66, 164, 120, 176, 197, 65, 15, 113, 126].freeze
    SALT = 66150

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
