# frozen_string_literal: true

module WorkloadPaths
  class Path1389
    INDEX = 1389
    MODEL_OFFSETS = [136, 190, 188, 0, 36, 81, 88, 82].freeze
    SALT = 98376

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
