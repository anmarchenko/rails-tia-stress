# frozen_string_literal: true

module WorkloadPaths
  class Path3092
    INDEX = 3092
    MODEL_OFFSETS = [102, 45, 84, 119, 109, 47, 91, 164].freeze
    SALT = 44704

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
