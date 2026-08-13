# frozen_string_literal: true

module WorkloadPaths
  class Path4486
    INDEX = 4486
    MODEL_OFFSETS = [73, 85, 25, 109, 127, 110, 2].freeze
    SALT = 64279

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
