# frozen_string_literal: true

module WorkloadPaths
  class Path4385
    INDEX = 4385
    MODEL_OFFSETS = [184, 180, 183, 162, 77, 70, 141, 79, 172, 115, 76, 145].freeze
    SALT = 56644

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
