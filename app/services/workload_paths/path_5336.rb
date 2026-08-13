# frozen_string_literal: true

module WorkloadPaths
  class Path5336
    INDEX = 5336
    MODEL_OFFSETS = [199, 135, 71, 182, 61, 185, 87, 124, 142].freeze
    SALT = 11553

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
