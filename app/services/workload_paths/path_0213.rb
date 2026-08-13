# frozen_string_literal: true

module WorkloadPaths
  class Path0213
    INDEX = 213
    MODEL_OFFSETS = [118, 161, 75, 12, 186, 96, 62, 145, 144].freeze
    SALT = 39146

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
