# frozen_string_literal: true

module WorkloadPaths
  class Path1881
    INDEX = 1881
    MODEL_OFFSETS = [116, 150, 111, 80, 168, 45, 127].freeze
    SALT = 32235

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
