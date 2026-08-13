# frozen_string_literal: true

module WorkloadPaths
  class Path2086
    INDEX = 2086
    MODEL_OFFSETS = [41, 143, 156, 113, 85, 185].freeze
    SALT = 64516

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
