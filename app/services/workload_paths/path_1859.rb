# frozen_string_literal: true

module WorkloadPaths
  class Path1859
    INDEX = 1859
    MODEL_OFFSETS = [134, 124, 123, 26, 86, 199, 24, 58, 198, 130, 196].freeze
    SALT = 97867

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
