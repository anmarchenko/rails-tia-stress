# frozen_string_literal: true

module WorkloadPaths
  class Path5238
    INDEX = 5238
    MODEL_OFFSETS = [1, 70, 116, 155, 37, 36, 175, 55, 146, 193, 39, 35].freeze
    SALT = 25083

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
