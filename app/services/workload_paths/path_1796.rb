# frozen_string_literal: true

module WorkloadPaths
  class Path1796
    INDEX = 1796
    MODEL_OFFSETS = [142, 76, 116, 195, 112, 192].freeze
    SALT = 14639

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
