# frozen_string_literal: true

module WorkloadPaths
  class Path2267
    INDEX = 2267
    MODEL_OFFSETS = [14, 199, 176, 91, 107, 66, 175, 113, 191].freeze
    SALT = 24276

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
