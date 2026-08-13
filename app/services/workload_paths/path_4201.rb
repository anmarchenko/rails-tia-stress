# frozen_string_literal: true

module WorkloadPaths
  class Path4201
    INDEX = 4201
    MODEL_OFFSETS = [7, 112, 13, 183, 167, 40, 0, 66, 65, 98, 88].freeze
    SALT = 91696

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
