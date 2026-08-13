# frozen_string_literal: true

module WorkloadPaths
  class Path1386
    INDEX = 1386
    MODEL_OFFSETS = [37, 51, 107, 59, 180, 185].freeze
    SALT = 64836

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
