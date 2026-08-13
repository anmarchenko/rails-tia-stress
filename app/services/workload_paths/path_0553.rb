# frozen_string_literal: true

module WorkloadPaths
  class Path0553
    INDEX = 553
    MODEL_OFFSETS = [152, 81, 86, 124, 48, 91, 87, 121, 129, 106, 119].freeze
    SALT = 40295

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
