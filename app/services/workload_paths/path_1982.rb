# frozen_string_literal: true

module WorkloadPaths
  class Path1982
    INDEX = 1982
    MODEL_OFFSETS = [175, 0, 197, 181].freeze
    SALT = 79229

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
