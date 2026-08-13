# frozen_string_literal: true

module WorkloadPaths
  class Path4376
    INDEX = 4376
    MODEL_OFFSETS = [56, 165, 184, 78, 175, 90, 4, 12, 156, 2, 126].freeze
    SALT = 73841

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
