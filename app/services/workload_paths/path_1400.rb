# frozen_string_literal: true

module WorkloadPaths
  class Path1400
    INDEX = 1400
    MODEL_OFFSETS = [69, 73, 199, 190, 72, 185, 32, 56, 23, 130, 88].freeze
    SALT = 60197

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
