# frozen_string_literal: true

module WorkloadPaths
  class Path1067
    INDEX = 1067
    MODEL_OFFSETS = [40, 151, 137, 86, 157, 53, 66, 43, 52, 78].freeze
    SALT = 91223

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
