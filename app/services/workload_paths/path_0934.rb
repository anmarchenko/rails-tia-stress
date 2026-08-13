# frozen_string_literal: true

module WorkloadPaths
  class Path0934
    INDEX = 934
    MODEL_OFFSETS = [172, 93, 100, 32, 191, 133, 165, 170, 147, 25].freeze
    SALT = 76699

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
