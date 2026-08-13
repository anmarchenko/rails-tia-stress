# frozen_string_literal: true

module WorkloadPaths
  class Path0786
    INDEX = 786
    MODEL_OFFSETS = [193, 75, 13, 185, 94, 64, 26, 136, 175, 100].freeze
    SALT = 41777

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
