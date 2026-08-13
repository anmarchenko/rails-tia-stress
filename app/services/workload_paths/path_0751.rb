# frozen_string_literal: true

module WorkloadPaths
  class Path0751
    INDEX = 751
    MODEL_OFFSETS = [18, 112, 131, 172, 15, 6, 150, 177, 193, 23].freeze
    SALT = 90184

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
