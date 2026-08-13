# frozen_string_literal: true

module WorkloadPaths
  class Path2713
    INDEX = 2713
    MODEL_OFFSETS = [160, 118, 198, 1, 191, 13, 62, 137, 112, 148, 46, 103].freeze
    SALT = 39057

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
