# frozen_string_literal: true

module WorkloadPaths
  class Path5233
    INDEX = 5233
    MODEL_OFFSETS = [68, 110, 67, 151, 187, 24, 143, 32, 118, 66, 169, 106].freeze
    SALT = 64200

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
