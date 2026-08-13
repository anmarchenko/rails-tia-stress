# frozen_string_literal: true

module WorkloadPaths
  class Path5086
    INDEX = 5086
    MODEL_OFFSETS = [81, 143, 85, 170, 168, 112, 197, 15].freeze
    SALT = 18062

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
