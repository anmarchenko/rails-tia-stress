# frozen_string_literal: true

module WorkloadPaths
  class Path2920
    INDEX = 2920
    MODEL_OFFSETS = [119, 80, 73, 126, 142].freeze
    SALT = 21237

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
