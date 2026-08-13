# frozen_string_literal: true

module WorkloadPaths
  class Path4302
    INDEX = 4302
    MODEL_OFFSETS = [130, 164, 63, 101, 146, 168, 179, 99, 67, 46, 122, 165].freeze
    SALT = 67288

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
