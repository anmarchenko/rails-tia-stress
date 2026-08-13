# frozen_string_literal: true

module WorkloadPaths
  class Path4128
    INDEX = 4128
    MODEL_OFFSETS = [16, 145, 190, 104, 90, 5, 24, 56, 121, 127, 111].freeze
    SALT = 83441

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
