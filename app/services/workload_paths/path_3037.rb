# frozen_string_literal: true

module WorkloadPaths
  class Path3037
    INDEX = 3037
    MODEL_OFFSETS = [108, 192, 36, 102, 53, 177, 163, 9, 90, 165, 130].freeze
    SALT = 79461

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
