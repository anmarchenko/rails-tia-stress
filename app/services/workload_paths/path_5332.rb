# frozen_string_literal: true

module WorkloadPaths
  class Path5332
    INDEX = 5332
    MODEL_OFFSETS = [166, 42, 154, 131, 108, 141, 157, 171, 51, 37, 13].freeze
    SALT = 58916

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
