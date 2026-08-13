# frozen_string_literal: true

module WorkloadPaths
  class Path0644
    INDEX = 644
    MODEL_OFFSETS = [86, 149, 76, 43, 26, 107, 50].freeze
    SALT = 60860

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
