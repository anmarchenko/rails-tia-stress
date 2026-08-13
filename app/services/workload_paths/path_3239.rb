# frozen_string_literal: true

module WorkloadPaths
  class Path3239
    INDEX = 3239
    MODEL_OFFSETS = [127, 79, 54, 12, 133, 115, 38, 159, 90, 160, 142].freeze
    SALT = 32732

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
