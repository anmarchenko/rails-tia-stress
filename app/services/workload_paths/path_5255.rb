# frozen_string_literal: true

module WorkloadPaths
  class Path5255
    INDEX = 5255
    MODEL_OFFSETS = [18, 108, 9, 54, 193, 111].freeze
    SALT = 86053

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
