# frozen_string_literal: true

module WorkloadPaths
  class Path5916
    INDEX = 5916
    MODEL_OFFSETS = [96, 115, 157, 114, 143, 125, 2, 184, 35, 118, 57, 86].freeze
    SALT = 43084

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
