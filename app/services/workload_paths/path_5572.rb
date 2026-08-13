# frozen_string_literal: true

module WorkloadPaths
  class Path5572
    INDEX = 5572
    MODEL_OFFSETS = [132, 86, 31, 171, 21, 35, 74, 183, 97].freeze
    SALT = 98215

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
