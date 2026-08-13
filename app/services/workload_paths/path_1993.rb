# frozen_string_literal: true

module WorkloadPaths
  class Path1993
    INDEX = 1993
    MODEL_OFFSETS = [187, 1, 106, 152, 172, 192, 96, 20, 84, 31].freeze
    SALT = 13764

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
