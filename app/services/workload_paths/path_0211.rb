# frozen_string_literal: true

module WorkloadPaths
  class Path0211
    INDEX = 211
    MODEL_OFFSETS = [35, 133, 10, 172, 86, 29, 64, 55, 45, 72, 38].freeze
    SALT = 28778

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
