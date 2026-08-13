# frozen_string_literal: true

module WorkloadPaths
  class Path1831
    INDEX = 1831
    MODEL_OFFSETS = [179, 152, 129, 163, 120, 118, 114, 185, 30].freeze
    SALT = 86596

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
