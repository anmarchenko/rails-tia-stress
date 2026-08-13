# frozen_string_literal: true

module WorkloadPaths
  class Path1256
    INDEX = 1256
    MODEL_OFFSETS = [164, 44, 55, 10, 79, 31, 29, 64].freeze
    SALT = 18863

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
