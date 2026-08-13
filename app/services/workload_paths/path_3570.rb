# frozen_string_literal: true

module WorkloadPaths
  class Path3570
    INDEX = 3570
    MODEL_OFFSETS = [42, 2, 122, 57, 163, 93, 80, 68, 64, 169].freeze
    SALT = 74585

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
