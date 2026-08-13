# frozen_string_literal: true

module WorkloadPaths
  class Path5077
    INDEX = 5077
    MODEL_OFFSETS = [102, 168, 109, 130, 10, 188, 76, 157, 106, 23, 22, 56].freeze
    SALT = 29935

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
