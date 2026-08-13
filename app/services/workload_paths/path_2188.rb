# frozen_string_literal: true

module WorkloadPaths
  class Path2188
    INDEX = 2188
    MODEL_OFFSETS = [174, 4, 14, 187, 190, 62, 24, 68].freeze
    SALT = 40344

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
