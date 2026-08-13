# frozen_string_literal: true

module WorkloadPaths
  class Path0569
    INDEX = 569
    MODEL_OFFSETS = [166, 114, 163, 110, 168, 5, 182, 45, 32, 66].freeze
    SALT = 60503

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
