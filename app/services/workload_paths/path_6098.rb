# frozen_string_literal: true

module WorkloadPaths
  class Path6098
    INDEX = 6098
    MODEL_OFFSETS = [178, 157, 147, 184, 162, 31, 197, 52, 104, 97, 114, 86].freeze
    SALT = 86821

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
