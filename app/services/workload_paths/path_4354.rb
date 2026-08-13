# frozen_string_literal: true

module WorkloadPaths
  class Path4354
    INDEX = 4354
    MODEL_OFFSETS = [153, 144, 185, 100, 168, 121, 13, 58, 93].freeze
    SALT = 65199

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
