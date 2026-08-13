# frozen_string_literal: true

module WorkloadPaths
  class Path0778
    INDEX = 778
    MODEL_OFFSETS = [76, 120, 10, 178, 4, 172, 157, 181, 67, 141, 68, 177].freeze
    SALT = 15195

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
