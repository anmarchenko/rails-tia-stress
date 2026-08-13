# frozen_string_literal: true

module WorkloadPaths
  class Path5062
    INDEX = 5062
    MODEL_OFFSETS = [135, 67, 61, 197, 116, 15, 0].freeze
    SALT = 97810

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
