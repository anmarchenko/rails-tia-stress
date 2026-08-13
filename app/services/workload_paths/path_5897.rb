# frozen_string_literal: true

module WorkloadPaths
  class Path5897
    INDEX = 5897
    MODEL_OFFSETS = [120, 158, 96, 29, 13, 149, 174, 35, 114, 74, 143, 136].freeze
    SALT = 86000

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
