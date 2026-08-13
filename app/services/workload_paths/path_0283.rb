# frozen_string_literal: true

module WorkloadPaths
  class Path0283
    INDEX = 283
    MODEL_OFFSETS = [82, 119, 14].freeze
    SALT = 16473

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
