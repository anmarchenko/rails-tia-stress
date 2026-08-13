# frozen_string_literal: true

module WorkloadPaths
  class Path0832
    INDEX = 832
    MODEL_OFFSETS = [71, 163, 31, 129, 174, 105].freeze
    SALT = 84581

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
