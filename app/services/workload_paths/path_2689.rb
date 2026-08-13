# frozen_string_literal: true

module WorkloadPaths
  class Path2689
    INDEX = 2689
    MODEL_OFFSETS = [168, 8, 68, 129, 88, 86, 173, 24, 189].freeze
    SALT = 71963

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
