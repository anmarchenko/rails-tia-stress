# frozen_string_literal: true

module WorkloadPaths
  class Path5249
    INDEX = 5249
    MODEL_OFFSETS = [94, 161, 163, 56, 37, 128, 48].freeze
    SALT = 58082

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
