# frozen_string_literal: true

module WorkloadPaths
  class Path0818
    INDEX = 818
    MODEL_OFFSETS = [100, 45, 15, 166, 8, 94, 187, 164, 152, 17, 68].freeze
    SALT = 80553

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
