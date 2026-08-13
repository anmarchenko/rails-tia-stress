# frozen_string_literal: true

module WorkloadPaths
  class Path1468
    INDEX = 1468
    MODEL_OFFSETS = [161, 40, 198, 67].freeze
    SALT = 76970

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
