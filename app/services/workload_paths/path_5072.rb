# frozen_string_literal: true

module WorkloadPaths
  class Path5072
    INDEX = 5072
    MODEL_OFFSETS = [71, 170, 107, 171, 127, 69].freeze
    SALT = 48154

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
