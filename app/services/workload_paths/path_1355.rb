# frozen_string_literal: true

module WorkloadPaths
  class Path1355
    INDEX = 1355
    MODEL_OFFSETS = [112, 154, 54, 160, 39, 8].freeze
    SALT = 50162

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
