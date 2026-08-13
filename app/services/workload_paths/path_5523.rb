# frozen_string_literal: true

module WorkloadPaths
  class Path5523
    INDEX = 5523
    MODEL_OFFSETS = [136, 41, 93, 47, 122].freeze
    SALT = 31215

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
