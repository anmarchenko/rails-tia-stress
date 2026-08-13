# frozen_string_literal: true

module WorkloadPaths
  class Path5472
    INDEX = 5472
    MODEL_OFFSETS = [129, 174, 17, 127, 54, 35, 34, 94, 169, 186, 71, 111].freeze
    SALT = 99266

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
