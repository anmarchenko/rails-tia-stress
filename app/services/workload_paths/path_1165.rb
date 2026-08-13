# frozen_string_literal: true

module WorkloadPaths
  class Path1165
    INDEX = 1165
    MODEL_OFFSETS = [113, 149, 198, 164, 159, 22, 141, 105, 176, 108, 144].freeze
    SALT = 32637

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
